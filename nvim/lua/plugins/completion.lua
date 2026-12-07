return {
  "Saghen/blink.cmp",
  version = "1.*",
  event = "InsertEnter",
  opts = {
    sources = {
      default = { "lsp", "path", "buffer" },
    },
    signature = { enabled = true },
    completion = {
      documentation = { auto_show = true },
    },
  },
}
