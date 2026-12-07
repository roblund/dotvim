-- return {
--   "catppuccin/nvim",
--   name = "catppuccin",
--   lazy = false,
--   priority = 1000,
--   opts = {
--     flavour = "mocha",
--     integrations = {
--       blink_cmp = true,
--       mason = true,
--       telescope = { enabled = true },
--       treesitter = true,
--     },
--   },
--   config = function(_, opts)
--     require("catppuccin").setup(opts)
--     vim.cmd.colorscheme("catppuccin")
--   end,
-- }

return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 999,
    opts = {},
    config = function()
      require("tokyonight").setup({
        style = "night",
        on_colors = function(c)
          c.bg = "#000000"
          c.comment = "#6F90C2"
        end,
        on_highlights = function(hl, c)
          hl.LineNr = {
            fg = "#505C6D",
          }
          hl.TabLine = {
            fg = c.cyan,
          }
          hl.StatusLine = {
            fg = "#d5d6db",
            bg = c.blue7,
          }
          hl.StatusLineNC = {
            fg = c.green1,
            bg = "#1a1a1a",
          }
        end,
      })

      vim.opt.background = "dark"
      vim.cmd([[colorscheme tokyonight-night]])
    end,
  },
}
