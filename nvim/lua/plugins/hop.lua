return {
  "smoka7/hop.nvim",
  version = "*",
  opts = {},
  keys = {
    { "s", "<cmd>HopWord<cr>", mode = { "n", "v" }, desc = "Hop to word" },
    { "S", "<cmd>HopChar1<cr>", mode = { "n", "v" }, desc = "Hop to character" },
    { "<leader>s", "<cmd>HopLineStart<cr>", mode = { "n", "v" }, desc = "Hop to line start" },
  },
}
