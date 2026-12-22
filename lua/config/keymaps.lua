-- use `vim.keymap.set` instead
local map = vim.keymap.set

map("i", "<C-d>", function()
  local new_text = vim.fn.input("Replace with?: ")
  local cmd = "normal! *Ncgn" .. new_text
  vim.cmd(cmd)
end, { desc = "replace current word" })

-- Align fstab/config columns while preserving comments (#) and blank lines
map("v", "<leader>ct", function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)

  local start_line = vim.fn.line("'<")
  local end_line = vim.fn.line("'>")
  local lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)

  local awk_script = [=[
    /^[[:space:]]*#/ || /^[[:space:]]*$/ { lines[NR] = $0; next }
    {
      lines[NR] = $0
      is_data[NR] = 1
      for (i = 1; i <= NF; i++) {
        if (length($i) > max[i]) max[i] = length($i)
      }
    }
    END {
      for (r = 1; r <= NR; r++) {
        if (!is_data[r]) {
          print lines[r]
        } else {
          n = split(lines[r], fields)
          out = ""
          for (i = 1; i <= n; i++) {
            if (i == n) out = out fields[i]
            else out = out sprintf("%-" (max[i] + 2) "s", fields[i])
          }
          print out
        }
      }
    }
  ]=]

  local aligned = vim.fn.systemlist({ "awk", awk_script }, lines)
  if vim.v.shell_error == 0 then
    vim.api.nvim_buf_set_lines(0, start_line - 1, end_line, false, aligned)
  else
    vim.notify("Alignment failed", vim.log.levels.ERROR)
  end
end, { desc = "Align Columns (preserve comments/blanks)" })

-- Multiple cursors (built in since Neovim 0.13, see `:h multicursor`)
map("n", "<C-n>", "1Q*", { desc = "Add cursor, go to next match" })
map("n", "<leader>m", function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "Clear multicursors" })
