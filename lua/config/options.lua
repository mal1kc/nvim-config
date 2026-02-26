-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.o.relativenumber = true
vim.o.scrolloff = 10
vim.g.root_spec = { "lsp", "cwd", "" }
if vim.g.neovide then
  vim.notify("opened in neovide loading specific settings to neovide", vim.log.levels.INFO)
  vim.o.guifont = "Iosevka Term:h15"
  vim.g.neovide_opacity = 0.9

  -- Function to update guifont
  -- local function update_guifont(increment)
  --   local current_size = tonumber(vim.o.guifont:match("h(%d+)"))
  --   if current_size then
  --     local new_size = current_size + increment
  --     vim.o.guifont = "Iosevka Term:h" .. new_size
  --   end
  -- end
  --
  -- -- Ctrl -
  -- vim.keymap.set("n", "<C-->", function()
  --   update_guifont(1)
  -- end, { noremap = true, silent = false, desc = "Increase font size (by +1)" })
  --
  -- -- Ctrl =
  -- vim.keymap.set("n", "<C-=>", function()
  --   update_guifont(-1)
  -- end, { noremap = true, silent = false, desc = "Decrease font size (by -1)" })

  vim.g.neovide_scale_factor = 1.0
  local change_scale_factor = function(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end
  vim.keymap.set("n", "<C-+>", function()
    change_scale_factor(1.25)
  end)
  vim.keymap.set("n", "<C-->", function()
    change_scale_factor(1 / 1.25)
  end)
  vim.keymap.set("n", "<C-=>", function()
    change_scale_factor(1.25)
  end)
end

if vim.fn.has("win32") == 1 then
  vim.o.shell = "pwsh"
end
