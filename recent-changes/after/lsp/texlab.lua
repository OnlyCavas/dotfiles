return {
  filetypes = { "tex", "latex", "plaintex" },
  settings = {
    texlab = {
      settings = {
        texlab = {
          build = {
            onSave = true,
            forwardSearchAfter = false,
          },
          chktex = {
            onEdit = false,
            onOpenAndSave = true,
          },
        },
      },
    },
  },
}
