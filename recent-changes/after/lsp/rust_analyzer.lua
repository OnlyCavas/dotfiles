 return {
    settings = {
      ["rust-analyzer"] = {
        cargo = {
          target = "riscv64gc-unknown-linux-gnu",
          features = { "tee" },
          -- features = { "tee", "ml_replay_token" },
          -- features = { "ml_replay_token" },
        },
      },
    },
  }
