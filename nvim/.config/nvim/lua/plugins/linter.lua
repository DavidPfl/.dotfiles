return {
  "mfussenegger/nvim-lint",
  opts = {
    linters = {
      sqlfluff = {
        args = {
          "lint",
          "--format=json",
          -- note: users will have to replace the --dialect argument accordingly
          -- "--dialect=postgres",
        },
      },
      ["markdownlint-cli2"] = {
        args = { "--config", vim.fn.stdpath("config") .. "/.markdownlint-cli2.yaml", "-" },
      },
    },
  },
}
