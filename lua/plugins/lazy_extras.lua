local ret_table = {}

-- for _, tool in ipairs({ "stylua", "shfmt" }) do
--   table.insert(opts.ensure_installed, tool)
-- end
local generate_table_fo_device = function(packages, device_name)
  if string.match(vim.fn.hostname(), device_name) then
    vim.notify("found matcing hostname for " .. device_name .. "adding lazyextras for device", vim.log.levels.INFO)
    for _, tool in ipairs(packages) do
      table.insert(ret_table, { import = tool })
    end
  end
end

generate_table_fo_device({
  "lazyvim.plugins.extras.dap.core",
  "lazyvim.plugins.extras.editor.snacks_explorer",
  -- "lazyvim.plugins.extras.lang.typescript",
  -- "lazyvim.plugins.extras.lang.vue",
}, "laptop")

generate_table_fo_device({
  "lazyvim.plugins.extras.editor.snacks_explorer",
}, "desktop")

return ret_table
