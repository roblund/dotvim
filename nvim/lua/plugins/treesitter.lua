return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local treesitter = require("nvim-treesitter")
    treesitter.setup({})
    treesitter.install({
      "vue",
      "typescript",
      "javascript",
      "tsx",
      "html",
      "css",
      "json",
      "lua",
      "markdown",
      "markdown_inline",
    })

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then
          return
        end

        if vim.treesitter.language.add(lang) then
          vim.treesitter.start(args.buf, lang)
          return
        end

        -- Auto-install a missing parser nvim-treesitter knows about, then start it
        if require("nvim-treesitter.parsers")[lang] then
          treesitter.install(lang):await(function(err)
            vim.schedule(function()
              if not err and vim.api.nvim_buf_is_valid(args.buf) and vim.treesitter.language.add(lang) then
                vim.treesitter.start(args.buf, lang)
              end
            end)
          end)
        end
      end,
    })

    -- Incremental selection on top of Neovim's built-in an/in node selection
    vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Start node selection" })
    vim.keymap.set("x", "<C-space>", "an", { remap = true, desc = "Grow selection to parent node" })
    vim.keymap.set("x", "<BS>", "in", { remap = true, desc = "Shrink selection to child node" })
  end,
}
