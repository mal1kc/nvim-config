function ensure_installed_for_device_by_device_name(a, opts)
  if type(opts) ~= "table" then
    opts = {}
  end

  -- Initialize if `ensure_installed` is not already a table
  if type(opts.ensure_installed) ~= "table" then
    opts.ensure_installed = {}
  end

  -- for _, tool in ipairs({ "stylua", "shfmt" }) do
  --   table.insert(opts.ensure_installed, tool)
  -- end

  if string.match(vim.fn.hostname(), "Laptop") then
    -- Add specific tools for laptops
    vim.notify("found matcing hostname for laptop adding mason packages")
    for _, tool in ipairs({ "stylua", "shfmt", "clangd", "ruff", "zls", "nil" }) do
      table.insert(opts.ensure_installed, tool)
    end
  end

  if string.match(vim.fn.hostname(), "desktop") then
    -- Add specific tools for laptops
    vim.notify("found matcing hostname for desktop adding mason packages")
    for _, tool in ipairs({ "cpplint", "stylua", "clangd", "ruff", "zls" }) do
      table.insert(opts.ensure_installed, tool)
    end
  end

  return opts
end

return {
  "mason-org/mason.nvim",
  ---@class MasonSettings
  opts = ensure_installed_for_device_by_device_name(_, { ensure_installed = {} }),
}
