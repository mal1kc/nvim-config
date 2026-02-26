-- yanked from https://gist.github.com/Retzudo/452491c0f6f3334e683a6098fc09ee59
return {
  {
    "neovim/nvim-lspconfig",
    opts = {

      -- setup = {
      -- gdscript = function(_, opts)
      --   local lspconfig = require("lspconfig")
      --   local configs = require("lspconfig.configs")
      --   local util = require("lspconfig.util")
      --   local root_files = { "project.godot" }
      --   if not configs.gdscript then
      --     configs.gdscript = {
      --       default_config = {
      --         filetypes = { "gdscript" },
      --         single_file_support = true,
      --         root_dir = util.root_pattern(unpack(root_files)),
      --       },
      --     }
      --   end
      --   lspconfig.gdscript.setup(opts)
      -- end,
      --
      -- gdshader_lsp = function(_, opts)
      --   local lspconfig = require("lspconfig")
      --   local configs = require("lspconfig.configs")
      --   local util = require("lspconfig.util")
      --   local root_files = { "project.godot" }
      --   if not configs.gdshader then
      --     configs.gddshader = {
      --       default_config = {
      --         filetypes = { "gdshader" },
      --         single_file_support = true,
      --         root_dir = util.root_pattern(unpack(root_files)),
      --       },
      --     }
      --   end
      --   lspconfig.gdshader.setup(opts)
      -- end,
      -- },
      servers = {
        gdscript = {},
        gdshader_lsp = {},
      },
    },
  },
  { "teatek/gdscript-extended-lsp.nvim", opts = { view_type = "floating", picker = "snacks" } },
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true, -- show hidden files
            ignored = false, -- don't show gitignored files
            exclude = { -- exclude specific patterns
              "*.uid", -- glob pattern for files ending with .uid
            },
          },
        },
      },
    },
  },
}
