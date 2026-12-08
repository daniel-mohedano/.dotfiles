return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        fortls = {
          settings = {
            fortls = {
              enableCodeActions = true,
              hoverSignature = true,
              provideHover = true,
              useSignatureHelp = true,
              maxLineLength = 120,
              variableHover = true,
            },
          },
        },
        gopls = {
          settings = {
            gopls = {
              ["ui.inlayhint.hints"] = {
                compositeLiteralFields = true,
                constantValues = true,
              },
              ["ui.codelenses"] = {
                test = true,
                generate = true,
              },
              ["ui.diagnostic.staticcheck"] = true,
            },
          },
        },
      },
    },
  },
}
