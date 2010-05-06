-- ~/.config/nvim/lua/plugins/ale.lua
return {
  {
    "dense-analysis/ale",
    event = "VeryLazy",
    config = function()
      -- Básico
      vim.g.ale_enabled = 1
      
      -- Linters
      vim.g.ale_linters = {
        javascript = {'jshint'},  -- Cambia a 'eslint' si quieres
        python = {'pylint'},
        lua = {'luacheck'},
      }
      
      -- Fixers (opcional)
      vim.g.ale_fixers = {
        javascript = {'prettier'},
        python = {'black'},
      }
      
      -- OPCIÓN A: Escaneo ligero (máquinas lentas)
      -- vim.g.ale_lint_on_enter = 1
      -- vim.g.ale_lint_on_save = 1
      -- vim.g.ale_lint_on_text_changed = 'never'
      -- vim.g.ale_lint_on_insert_leave = 0
      
      -- OPCIÓN B: Escaneo en tiempo real
      vim.g.ale_lint_on_enter = 1
      vim.g.ale_lint_on_save = 1
      vim.g.ale_lint_on_text_changed = 'normal'
      vim.g.ale_lint_on_insert_leave = 1
      vim.g.ale_lint_delay = 300  -- ms entre escaneos
      
      -- JSHint
      vim.g.ale_javascript_jshint_executable = '/home/Derik/.local/bin/jshint-for-ale'
      vim.g.ale_javascript_jshint_options = '--config /home/Derik/.jshintrc'
      vim.g.ale_javascript_jshint_use_global = 0
      
      -- ESLint (alternativa)
      vim.g.ale_javascript_eslint_use_global = 1
      
      -- Interfaz
      vim.g.ale_sign_error = '✗'
      vim.g.ale_sign_warning = '⚠'
      vim.g.ale_echo_cursor = 1
      vim.g.ale_echo_msg_format = '%s'
      vim.g.ale_open_list = 0
      
      -- Auto-fix (desactivado por defecto)
      vim.g.ale_fix_on_save = 0
      
      -- Atajos
      local opts = { noremap = true, silent = true }
      vim.api.nvim_set_keymap('n', '<leader>aj', '<Plug>(ale_next_wrap)', opts)
      vim.api.nvim_set_keymap('n', '<leader>ak', '<Plug>(ale_previous_wrap)', opts)
      vim.api.nvim_set_keymap('n', '<leader>al', ':ALELint<CR>', opts)
      vim.api.nvim_set_keymap('n', '<leader>at', ':ALEToggle<CR>', opts)
      vim.api.nvim_set_keymap('n', '<leader>af', ':ALEFix<CR>', opts)
      
      -- Comandos útiles
      vim.api.nvim_create_user_command('TestESLint', function()
        if vim.fn.executable('eslint') == 1 then
          vim.g.ale_linters = { javascript = {'eslint'} }
          print('Cambiado a ESLint')
        else
          print('Instala ESLint: npm install -g eslint')
        end
      end, {})
      
      vim.api.nvim_create_user_command('TestJSHint', function()
        vim.g.ale_linters = { javascript = {'jshint'} }
        print('Cambiado a JSHint')
      end, {})
    end
  }
}
