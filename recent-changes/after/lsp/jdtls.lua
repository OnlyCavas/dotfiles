return {
  cmd = function(dispatchers, config)
    local root = config.root_dir or vim.fn.getcwd()
    local name = vim.fn.fnamemodify(root, ':t') .. '-' .. vim.fn.sha256(root):sub(1, 8)
    local workspace = vim.fn.stdpath('cache') .. '/jdtls/workspace/' .. name

    return vim.lsp.rpc.start({
      'jdtls', -- wrapper script on PATH (Mason's bin dir or your package manager)
      '-data', workspace,
      '--jvm-arg=-Xmx2G',
      '--jvm-arg=-XX:+UseParallelGC',
      -- Lombok: uncomment and point to your jar
      -- '--jvm-arg=-javaagent:' .. vim.fn.expand('~/.local/share/lombok/lombok.jar'),
    }, dispatchers)
  end,

  filetypes = { 'java' },

  root_markers = {
    'mvnw', 'gradlew',
    'pom.xml', 'build.gradle', 'build.gradle.kts',
    'settings.gradle', 'settings.gradle.kts',
    '.git',
  },

  init_options = {
    bundles = {}, -- java-debug-adapter / java-test jars go here later
  },

  settings = {
    java = {
      configuration = { updateBuildConfiguration = 'automatic' },
      eclipse = { downloadSources = true },
      maven = { downloadSources = true },
      implementationsCodeLens = { enabled = false },
      referencesCodeLens = { enabled = false },
      signatureHelp = { enabled = true },
      contentProvider = { preferred = 'fernflower' },
      completion = {
        favoriteStaticMembers = {
          'org.junit.jupiter.api.Assertions.*',
          'org.mockito.Mockito.*',
          'org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*',
          'org.springframework.test.web.servlet.result.MockMvcResultMatchers.*',
        },
        importOrder = { 'java', 'javax', 'jakarta', 'org', 'com', '' },
      },
      sources = {
        organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 },
      },
    },
  },
}
