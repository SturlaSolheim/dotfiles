return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      {
        "saghen/blink.cmp",
        version = "1.*",
        opts = {
          enabled = function()
            return vim.tbl_contains({
              "javascript",
              "javascriptreact",
              "typescript",
              "typescriptreact",
            }, vim.bo.filetype) and vim.bo.buftype == "" and vim.b.completion ~= false
          end,
          keymap = { preset = "default" },
          cmdline = { enabled = false },
          completion = {
            list = { selection = { preselect = false, auto_insert = false } },
            documentation = { auto_show = true },
          },
        },
        opts_extend = { "sources.default" },
      },
    },
    config = function()
      vim.lsp.config("ts_ls", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "ts_ls" },
        automatic_enable = {
          exclude = { "kotlin_lsp" },
        },
      })
    end
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- Use new vim.lsp.config API
      -- vim.lsp.config('lua_ls', {
      --   capabilities = capabilities
      -- })

      -- vim.lsp.config('gopls', {
      --   capabilities = capabilities,
      --   settings = {
      --     gopls = {
      --       analyses = {
      --         unusedparams = true,
      --       },
      --       staticcheck = true,
      --       gofumpt = true,
      --     },
      --   },
      -- })


      -- Configure diagnostics
      vim.diagnostic.config({
        virtual_text = false,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = false,
      })


      -- Show line diagnostics automatically in hover window
      -- vim.o.updatetime = 250
      -- vim.cmd [[autocmd CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, {focus=false})]]
      -- vim.cmd [[autocmd CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, {focus=false})]]

      vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
      vim.keymap.set('n', 'gr', vim.lsp.buf.references, {})
      vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})
      vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, {})
      vim.keymap.set('n', '<leader>z', vim.diagnostic.open_float, {})
      vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, {})
      vim.keymap.set('n', ']d', vim.diagnostic.goto_next, {})
    end
  }
}
