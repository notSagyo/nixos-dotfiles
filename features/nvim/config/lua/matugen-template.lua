local M = {}

function M.setup()
  ---------- DEFAULT ----------
  require("base16-colorscheme").setup({
    -- Background tones
    base00 = "{{colors.surface.default.hex}}", -- Default Background
    base01 = "{{colors.surface_container.default.hex}}", -- Lighter Background (status bars)
    base02 = "{{colors.surface_container_high.default.hex}}", -- Selection Background
    base03 = "{{colors.outline.default.hex}}", -- Comments, Invisibles
    -- Foreground tones
    base04 = "{{colors.on_surface_variant.default.hex}}", -- Dark Foreground (status bars)
    base05 = "{{colors.on_surface.default.hex}}", -- Default Foreground
    base06 = "{{colors.on_surface.default.hex}}", -- Light Foreground
    base07 = "{{colors.on_background.default.hex}}", -- Lightest Foreground
    -- Accent colors
    base08 = "{{colors.error.default.hex}}", -- Variables, XML Tags, Errors
    base09 = "{{colors.tertiary.default.hex}}", -- Integers, Constants
    base0A = "{{colors.secondary.default.hex}}", -- Classes, Search Background
    base0B = "{{colors.primary.default.hex}}", -- Strings, Diff Inserted
    base0C = "{{colors.tertiary_fixed_dim.default.hex}}", -- Regex, Escape Chars
    base0D = "{{colors.primary_fixed_dim.default.hex}}", -- Functions, Methods
    base0E = "{{colors.secondary_fixed_dim.default.hex}}", -- Keywords, Storage
    base0F = "{{colors.error_container.default.hex}}", -- Deprecated, Embedded Tags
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
