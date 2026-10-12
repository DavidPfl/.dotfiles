return {
  "saghen/blink.cmp",
  opts = {
    completion = {
      menu = {
        auto_show = true, -- Show suggestions automatically while typing
      },
    },
    keymap = {
      preset = "default",
      ["<CR>"] = false, -- Override inherited Enter acceptance, even after LazyVim merges opts
      ["<C-y>"] = false, -- Only Tab accepts completions
      ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
    },
  },
}
