return {
  {
    "iamcco/markdown-preview.nvim",
    init = function()
      vim.g.mkdp_markdown_css = vim.fn.stdpath("config") .. "/css/markdown-preview.css"
    end,
  },
}
