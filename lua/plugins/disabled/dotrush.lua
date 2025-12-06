if true then
  return {}
else
  return {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dotrush = {},
      },
    },
    setup = {
      dotrush = function(_, opts)
        local lspconfig = require("lspconfig")
        local configs = require("lspconfig.configs")
        local util = require("lspconfig.util")

        local root_files = {
          "*.sln",
        }

        if not configs.dotrush then
          configs.dotrush = {
            default_config = {
              cmd = { vim.fn.expand("~/.dotnet/dotrush/DotRush") },
              filetypes = { "cs", "xaml" },
              single_file_support = true,
              root_dir = util.root_pattern(unpack(root_files)),
              settings = {
                -- default settings here
              },
            },
            commands = {},
            docs = {
              description = [[ 
                ]],
            },
          }
        end
        lspconfig.dotrush.setup(opts)
      end,
    },
  }
end

-- return {
--   "neovim/nvim-lspconfig",
--   opts = {
--     setup = {
--       jedi_language_server = function(_, opts)
--         local lspconfig = require("lspconfig")
--
--         -- Merge default capabilities for completion support (cmp, etc.)
--         local capabilities = require("cmp_nvim_lsp").default_capabilities()
--         opts.capabilities = vim.tbl_deep_extend("force", opts.capabilities or {}, capabilities)
--
--         -- Set up the LSP
--         lspconfig.jedi_language_server.setup(opts)
--
--         return true -- Tell LazyVim we handled the setup
--       end,
--     },
--   },
-- }
