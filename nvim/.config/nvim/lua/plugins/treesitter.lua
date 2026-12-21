return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    -- main = "nvim-treesitter.configs",
    build = ":TSUpdate",
    opts = {
      auto_install = true,
      ensure_installed = {
        "bash",
        "markdown",
        "markdown_inline",
        "ruby",
        "html",
        "css",
        "scss",
        "javascript",
        "java",
        "kotlin",
        "typescript",
        "tsx",
        "json",
        "lua",
        "go",
        "gomod",
        "gowork",
      },
      highlight = { enable = true },
      indent = { enable = true },
    },
  }
}
