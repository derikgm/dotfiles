-- ~/.config/nvim/lua/plugins/ale.lua
return {
  {
    "dense-analysis/ale",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      -- Configuración mínima y eficiente
      vim.g.ale_enabled = 1
      vim.g.ale_lint_on_enter = 1
      vim.g.ale_lint_on_save = 1
      vim.g.ale_lint_on_text_changed = 'never'  -- ¡Clave para RAM!
      
      -- Solo JSHint (ligero y global)
      vim.g.ale_linters = {
        javascript = {'jshint'},
        javascriptreact = {'jshint'},
        typescript = {},        -- Opcional: añadir 'tsc' después
        typescriptreact = {},
      }
      
      -- Ruta absoluta CORRECTA (gracias al symlink)
      vim.g.ale_javascript_jshint_executable = '/home/Derik/.npm-global/bin/jshint'
      
      -- Configuración visual
      vim.g.ale_sign_error = '✗'
      vim.g.ale_sign_warning = '⚠'
      vim.cmd('highlight ALEErrorSign ctermfg=red')
      vim.cmd('highlight ALEWarningSign ctermfg=yellow')
      
      -- Atajos útiles
      vim.keymap.set('n', '[e', '<Plug>(ale_previous_wrap)', {desc = 'Error anterior'})
      vim.keymap.set('n', ']e', '<Plug>(ale_next_wrap)', {desc = 'Error siguiente'})
      vim.keymap.set('n', '<leader>ae', '<cmd>ALEDetail<CR>', {desc = 'Detalle error'})
    end,
  }
}
