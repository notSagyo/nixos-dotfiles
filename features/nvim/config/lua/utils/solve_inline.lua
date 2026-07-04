local M = {}

function M.go()
  local formula
  local start_idx, end_idx
  local was_visual = false

  -- Check visual selection first
  local mode = vim.fn.mode()

  if mode == "v" or mode == "V" or mode == "\22" then
    was_visual = true

    local start_pos = vim.fn.getpos("v")
    local end_pos = vim.fn.getpos(".")

    local row1, col1 = start_pos[2], start_pos[3]
    local row2, col2 = end_pos[2], end_pos[3]

    -- Normalize order
    if row1 > row2 or (row1 == row2 and col1 > col2) then
      row1, row2 = row2, row1
      col1, col2 = col2, col1
    end

    -- Only support single-line selection
    if row1 == row2 then
      local line = vim.api.nvim_get_current_line()

      start_idx = col1
      end_idx = col2

      formula = line:sub(start_idx, end_idx)
    end
  end

  -- Fallback to regex on current line
  if not formula then
    local line = vim.api.nvim_get_current_line()

    start_idx, end_idx = line:find("[%-%d%.][%d%s%+%-%*/%.%^%%%(%)]*%d")

    if start_idx and end_idx then
      formula = line:sub(start_idx, end_idx)
    end
  end

  if formula then
    local success, result = pcall(load("return " .. formula))

    if success and type(result) == "number" then
      local line = vim.api.nvim_get_current_line()

      local new_line = line:sub(1, start_idx - 1) .. result .. line:sub(end_idx + 1)

      vim.api.nvim_set_current_line(new_line)

      -- Exit visual mode
      if was_visual then
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
      end
    end
  end
end

return M
