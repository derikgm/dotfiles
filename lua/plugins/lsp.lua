-- En tu archivo de configuración de plugins (ej: ~/.config/nvim/lua/plugins/lsp.lua)
return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",       -- Gestor de instalación opcional (recomendado)
      "williamboman/mason-lspconfig.nvim", -- Puente entre mason y lspconfig
      "hrsh7th/cmp-nvim-lsp",          -- Para autocompletado (opcional pero útil)
    },
    config = function()
      -- 1. Configurar mason primero (si lo usas)
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "html", "cssls", "jsonls", "tsserver" }, -- Instala automáticamente
        automatic_installation = true, -- Mason instala los LSP que faltan
      })

      -- 2. Configurar capacidades mejoradas (para autocompletado)
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- 3. Configurar cada servidor LSP
      local lspconfig = require("lspconfig")
      
      -- Servidor HTML (de vscode-langservers-extracted)
      lspconfig.html.setup({
        capabilities = capabilities,
      })
      
      -- Servidor CSS (de vscode-langservers-extracted)
      lspconfig.cssls.setup({
        capabilities = capabilities,
      })
      
      -- Servidor JSON (de vscode-langservers-extracted)
      lspconfig.jsonls.setup({
        capabilities = capabilities,
      })
      
      -- Servidor TypeScript/JavaScript (tsserver - paquete npm aparte)
      lspconfig.tsserver.setup({
        capabilities = capabilities,
      })
      
      -- 4. (OPCIONAL) Configurar atajos de teclado útiles
      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Ir a definición' })
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Mostrar documentación' })
      vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'Mostrar referencias' })
      vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Acciones de código' })
    end,
  },
}
