local function mason_pkgs_by_device_name(_, opts)
  if type(opts) ~= "table" then
    opts = {}
  end

  local generate_table_fo_device = function(packages, device_name)
    if string.match(vim.fn.hostname(), device_name) then
      vim.notify("found matcing hostname for " .. device_name .. "adding mason packages", vim.log.levels.INFO)
      for _, tool in ipairs(packages) do
        table.insert(opts.ensure_installed, tool)
      end
    end
  end

  -- Initialize if `ensure_installed` is not already a table
  if type(opts.ensure_installed) ~= "table" then
    opts.ensure_installed = {}
  end

  -- for _, tool in ipairs({ "stylua", "shfmt" }) do
  --   table.insert(opts.ensure_installed, tool)
  -- end

  generate_table_fo_device({
    "clangd",
    "cpplint",
    "nil",
    "ruff",
    "shfmt",
    "stylua",
    "zls",
  }, "laptop")

  generate_table_fo_device({
    "clangd",
    "cpplint",
    "ruff",
    "stylua",
    "zls",
  }, "desktop")

  return opts
end

return {
  "mason-org/mason.nvim",
  ---@class MasonSettings
  opts = mason_pkgs_by_device_name(_, { ensure_installed = {} }),
}
