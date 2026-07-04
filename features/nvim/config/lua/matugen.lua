local M = {}

function M.setup()
  ---------- DEFAULT ----------
  require("base16-colorscheme").setup({
    -- Background tones
    base00 = "#282828", -- Default Background
    base01 = "#3c3836", -- Lighter Background (status bars)
    base02 = "#474240", -- Selection Background
    base03 = "#786f6b", -- Comments, Invisibles
    -- Foreground tones
    base04 = "#ebdbb2", -- Dark Foreground (status bars)
    base05 = "#fbf1c7", -- Default Foreground
    base06 = "#fbf1c7", -- Light Foreground
    base07 = "#fbf1c7", -- Lightest Foreground
    -- Accent colors
    base08 = "#fb4934", -- Variables, XML Tags, Errors
    base09 = "#83a598", -- Integers, Constants
    base0A = "#fabd2f", -- Classes, Search Background
    base0B = "#b8bb26", -- Strings, Diff Inserted
    base0C = "#96e9c9", -- Regex, Escape Chars
    base0D = "#e8e995", -- Functions, Methods
    base0E = "#fcd782", -- Keywords, Storage
    base0F = "#7d0d00", -- Deprecated, Embedded Tags
  })

  --------- CUSTOM - TRANSPARENCY ----------
  local transparency_groups = {
    -- Core
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "FloatTitle",

    -- UI
    "LineNr",
    "SignColumn",
    "EndOfBuffer",
    "CursorLineNr",
    "VertSplit",
    "WinSeparator",

    -- Popups / Menus
    "Pmenu",

    -- Mini.diff
    "MiniDiffSignAdd",
    "MiniDiffSignChange",
    "MiniDiffSignDelete",
  }

  for _, group in ipairs(transparency_groups) do
    vim.api.nvim_set_hl(0, group, { bg = "none" })
  end

  --------- CUSTOM - COLORS ----------
  -- Fix low visibility commas, colons, and HTML elements
  local colors = require("base16-colorscheme").colors

  if colors then
    local clear_ui_groups = {
      ["Delimiter"] = { fg = colors.base03 },
      ["Operator"] = { fg = colors.base03 },
      ["SpecialChar"] = { fg = colors.base03 },

      -- Tree-sitter
      ["@punctuation.delimiter"] = { fg = colors.base03 }, -- Commas, semicolons
      ["@punctuation.special"] = { fg = colors.base03 }, -- Special punct.
    }

    -- Apply standard string-keyed groups
    for _, group in ipairs({ "Delimiter", "Operator", "SpecialChar" }) do
      vim.api.nvim_set_hl(0, group, { fg = colors.base03 })
    end

    -- Apply specific advanced Tree-sitter / JSON map keys
    for group, setting in pairs(clear_ui_groups) do
      if type(group) == "string" then
        vim.api.nvim_set_hl(0, group, setting)
      end
    end
  end
end

-- Register a signal handler for SIGUSR1 (matugen updates)
local signal = vim.uv.new_signal()
signal:start(
  "sigusr1",
  vim.schedule_wrap(function()
    package.loaded["matugen"] = nil
    require("matugen").setup()
  end)
)

return M
