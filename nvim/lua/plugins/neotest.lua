return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "nvim-neotest/neotest-jest",
    "marilari88/neotest-vitest",
  },
  keys = {
    { "<leader>0", function() require("neotest").run.run() end, desc = "Test nearest test" },
    { "<leader>9", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Test this file" },
    { "<leader>8", function() require("neotest").output.open({ enter = false }) end, desc = "Open the test output" },
  },
  config = function()
    require("neotest").setup({
      adapters = {
        require("neotest-jest")({
          -- The adapter's default lookup calls vim.fn.glob, which errors in neotest's async (fast event) context
          jestConfigFile = function(path)
            return vim.fs.find({ "jest.config.ts", "jest.config.js" }, {
              path = vim.fs.dirname(path),
              upward = true,
            })[1]
          end,
        }),
        require("neotest-vitest"),
      },
      icons = {
        passed = "P",
        failed = "F",
        running = ">",
        skipped = "#",
        unknown = "?",
      },
      quickfix = {
        open = false,
      },
    })
  end,
}
