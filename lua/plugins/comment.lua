return {
  "numToStr/Comment.nvim",
  lazy = false,
  config = function()
    require("Comment").setup({
      -- La configuración básica es suficiente
      toggler = {
        line = 'gcc',  -- Alternar línea actual
        block = 'gbc', -- Alternar bloque actual
      },
      opleader = {
        line = 'gc',   -- Alternar líneas seleccionadas
        block = 'gb',  -- Alternar bloque seleccionado
      },
    })

    -- Mapea Ctrl+_ (que es Ctrl+/) a los operadores nativos del plugin
    vim.keymap.set('n', '<C-_>', 'gcc', { desc = 'Comentar/descomentar línea', remap = true })
    vim.keymap.set('v', '<C-_>', 'gc', { desc = 'Comentar/descomentar selección', remap = true })
    
    -- Opcional: También mapear en modo Insertar para comentar y seguir insertando
   
  vim.keymap.set('i', '<C-_>', '<Esc><Cmd>normal gcc<CR>A', { desc = 'Comentar línea y seguir insertando' })

  end
}
