return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    scroll = { enabled = false },
    indent = {
      enabled = false,
    },
    dashboard = {
      preset = {
        keys = {
          -- { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          {
            icon = "󱓧 ",
            key = "t",
            desc = "Take Notes",
            action = ":cd ~/Documents/Notes/ | e General.md | lua vim.cmd.Outline() Snacks.explorer()",
          },
          {
            action = ":lua Snacks.picker.projects()",
            desc = "Projects",
            icon = " ",
            key = "p",
          },
          -- { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          { icon = "󰒲 ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
          -- { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
          -- { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
          -- {
          --   icon = " ",
          --   key = "c",
          --   desc = "Config",
          --   action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
          -- },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
        header = [[
   ▄███████░   ▄███████░   ▄█████▄    ▄█░  █▄    ▄█████▄ 
  ███░  ███░  ███░  ███░  ███░  ███░ ███░  ███░ ███░  ███░
  ███░  █▀    ███░  ███░  ███░  █▀   ███░  ███░ ███░  ███░
  ███░        ███░  ███░ ▄███░       ███▄▄▄███░ ███░  ███░
▀██████████░ ██████████░ ▀███░███▄   ▀▀▀▀▀▀███░ ███░  ███░
        ███░  ███░  ███░  ███░  ███░ ▄██░  ███░ ███░  ███░
   ▄█░  ███░  ███░  ███░  ███░  ███░ ███░  ███░ ███░  ███░
 ▄███████▀    ███░  █▀     ██████▀    ▀█████▀    ▀█████▀ 
]],
      },
    },
    picker = {
      sources = {
        files = {
          hidden = true,
        },
        explorer = {
          hidden = true,
          trash = true,
          cycle = true,
          auto_close = true,
          layout = {
            { preview = true },
            layout = {
              -- width = 0.12,
              box = "horizontal",
              width = 0.8,
              height = 0.8,
              {
                box = "vertical",
                border = "rounded",
                title = "{source} {live} {flags}",
                title_pos = "center",
                { win = "input", height = 1, border = "bottom" },
                { win = "list", border = "none" },
              },
              { win = "preview", border = "rounded", width = 0.7, title = "{preview}" },
            },
          },
        },
      },
    },
  },
}
