return {
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  cmd = { "gopls" },
  settings = {
    gopls = {
      gofumpt            = true,
      staticcheck        = true,
      codelenses         = {
        generate = true,
        test = true,
        tidy = true
      },
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
      usePlaceholders    = true,
      completeUnimported = true,
    },
  },
}
