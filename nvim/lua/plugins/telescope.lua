return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = "Telescope",
  keys = {
    { "<C-p>",      "<cmd>Telescope find_files<cr>",                desc = "Find files" },
    { "<leader>b",  "<cmd>Telescope buffers<cr>",                   desc = "Buffers" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>",                 desc = "Live grep" },
    { "<leader>fb", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Find in current buffer" },
    { "<leader>ff", "<cmd>Telescope treesitter<cr>",                desc = "Find symbol in current buffer" },
    { "<leader>fr", "<cmd>Telescope resume<cr>",                    desc = "Resume the last picker" },
    { "<leader>fq", "<cmd>Telescope quickfix<cr>",                  desc = "Quickfix list" },
    {
      "<leader>fw",
      function() require("telescope.builtin").grep_string({ additional_args = { "--hidden" } }) end,
      desc = "Find word under cursor",
    },
    { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>",   desc = "Help tags" },
    { "<leader>km", "<cmd>Telescope keymaps<cr>",     desc = "Keymaps" },
  },
  opts = function()
    local actions = require("telescope.actions")

    return {
      defaults = {
        layout_config = {
          prompt_position = "top",
        },
        sorting_strategy = "ascending",
        mappings = {
          i = {
            ["<C-q>"] = actions.send_to_qflist + actions.open_qflist,
            ["<C-S-j>"] = actions.send_selected_to_qflist + actions.open_qflist,
            ["<Tab>"] = actions.toggle_selection + actions.move_selection_next,
            ["<S-Tab>"] = actions.toggle_selection + actions.move_selection_previous,
          },
        },
      },
      pickers = {
        lsp_references = { theme = "ivy", show_line = false },
        buffers = { theme = "ivy" },
        current_buffer_fuzzy_find = { theme = "ivy" },
        treesitter = { theme = "ivy" },
      },
    }
  end,
}
