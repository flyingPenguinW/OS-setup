return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {
          root_dir = function(fname)
            return vim.fn.stdpath("config")
          end,
          workspace = {
            checkThirdParty = false,
          },
        },
      },
    },
  },
}
