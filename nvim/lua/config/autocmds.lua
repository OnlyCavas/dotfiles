vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if not client then return end

    local map = function(mode, keys, func, desc)
      vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    map("n", "gd", function() Snacks.picker.lsp_definitions() end, "Goto Definition")
    map("n", "gD", function() Snacks.picker.lsp_declarations() end, "Goto Declaration")
    map("n", "gi", function() Snacks.picker.lsp_implementations() end, "Goto Implementation")
    map("n", "gr", function() Snacks.picker.lsp_references() end, "Goto References")
    map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, "Goto Type Definition") -- often bound to gy
    map("n", "K",
      function() vim.lsp.buf.hover({ border = "rounded", max_width = 80, max_height = 20 }) end,
      "Hover Documentation"
    )
    map("n", "<C-k>", vim.lsp.buf.signature_help, "Signature Help")
    map("n", "<space>rn", vim.lsp.buf.rename, "Rename symbol")
    map({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, "Code Action")
    map("n", "gl", vim.diagnostic.open_float, "Show Line Diagnostic")
    map("n", "[d", vim.diagnostic.goto_prev, "Prev Diagnostic")
    map("n", "]d", vim.diagnostic.goto_next, "Next Diagnostic")
    map("n", "<leader>q", vim.diagnostic.setloclist, "Diagnostics → Loclist")
    map("n", "<leader>ws", function() Snacks.picker.lsp_workspace_symbols() end, "Workspace Symbols")
    map("n", "<leader>ds", function() Snacks.picker.lsp_symbols() end, "Document Symbols")
    map("n", "<leader>v", "<cmd>vsplit | lua vim.lsp.buf.definition()<cr>", "Goto Definition in Vertical Split")
  end
})

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    vim.api.nvim_set_hl(0, "StatusLineTerm", { link = "StatusLine" })
    vim.api.nvim_set_hl(0, "StatusLineTermNC", { link = "StatusLineNC" })

    vim.api.nvim_set_hl(0, 'MiniCursorword', { link = 'Visual' })
    vim.api.nvim_set_hl(0, 'MiniCursorwordCurrent', { link = 'Visual' })
  end,
})

vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
  group = vim.api.nvim_create_augroup("todo-highlights", { clear = true }),
  callback = function()
    vim.fn.clearmatches()

    local keywords = {
      { pattern = "TODO",  hl = "TodoBg" },
      { pattern = "FIXME", hl = "FixmeBg" },
      { pattern = "FIX",   hl = "FixmeBg" },
      { pattern = "NOTE",  hl = "NoteBg" },
      { pattern = "HACK",  hl = "HackBg" },
      { pattern = "WARN",  hl = "WarnBg" },
    }

    for _, kw in ipairs(keywords) do
      vim.fn.matchadd(kw.hl, '\\<' .. kw.pattern .. '\\>')
    end
  end,
})

-- YANK COLOR
vim.api.nvim_set_hl(0, "YankFlash", { bg = "#31748f" })

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "YankFlash", timeout = 200 })
  end,
})

-- when leave buffer, disable lsp
vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    for _, client in ipairs(vim.lsp.get_clients()) do
      client.stop(true)
    end
  end,
})

-- format json files
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "json" },
  callback = function()
    vim.api.nvim_set_option_value("formatprg", "jq", { scope = "local" })
  end,
})
