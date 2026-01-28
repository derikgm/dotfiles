-- Modo normal: Alt + flechas (mover línea)
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Mover línea abajo" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Mover línea arriba" })

vim.keymap.set("i", "<A-Down>", "<Esc>:m .+1<CR>==gi", { desc = "Mover línea abajo (insert)" })
vim.keymap.set("i", "<A-Up>", "<Esc>:m .-2<CR>==gi", { desc = "Mover línea arriba (insert)" })
--
--
local M = {}

-- Función para vista previa de Markdown
function M.markdown_preview()
  -- Guardar el archivo actual
  vim.cmd('write')
  
  -- Obtener el nombre del archivo actual
  local filename = vim.fn.expand('%')
  
  -- Crear un split horizontal de 10 líneas
  vim.cmd('below 10new')
  
  -- Establecer opciones del buffer de vista previa
  vim.bo.buftype = 'nofile'
  vim.bo.readonly = true
  vim.bo.modifiable = false
  
  -- Intentar usar pandoc para renderizar
  local cmd = string.format('pandoc "%s" -t plain 2>/dev/null', filename)
  local output = vim.fn.system(cmd)
  
  if vim.v.shell_error ~= 0 then
    -- Si pandoc falla, mostrar mensaje y contenido crudo
    vim.api.nvim_buf_set_lines(0, 0, -1, false, {
      '=== VISTA PREVIA MARKDOWN ===',
      '==============================',
      'Instala pandoc para mejor vista previa',
      '',
      '=== CONTENIDO CRUDO ===',
      ''
    })
    
    -- Leer el archivo directamente
    local lines = vim.fn.readfile(filename)
    vim.api.nvim_buf_set_lines(0, -1, -1, false, lines)
  else
    -- Mostrar output de pandoc
    local lines = vim.split(output, '\n')
    vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  end
  
  -- Volver al buffer original
  vim.cmd('wincmd k')
  
  -- Nombrar la ventana de vista previa
  vim.cmd('file [Markdown-Preview]')
end

-- Configurar atajos de teclado
function M.setup_keymaps()
  local opts = { noremap = true, silent = true }
  vim.keymap.set('n', '<leader>mp', M.markdown_preview, opts)
  
  -- Atajo adicional para actualizar vista previa
  vim.keymap.set('n', '<leader>mr', function()
    vim.cmd('wincmd j')  -- Ir a la ventana de abajo
    vim.cmd('enew!')      -- Limpiar buffer
    vim.cmd('wincmd k')  -- Volver arriba
    M.markdown_preview()  -- Regenerar vista previa
  end, opts)
end

-- Auto-comando para actualizar vista previa al guardar
function M.setup_autocmds()
  vim.api.nvim_create_autocmd('BufWritePost', {
    pattern = '*.md',
    callback = function()
      -- Solo actualizar si existe una ventana llamada [Markdown-Preview]
      local windows = vim.api.nvim_list_wins()
      for _, win in ipairs(windows) do
        local buf = vim.api.nvim_win_get_buf(win)
        local name = vim.api.nvim_buf_get_name(buf)
        if name:find('Markdown%-Preview') then
          vim.schedule(function()
            -- Ir a la ventana de vista previa
            vim.api.nvim_set_current_win(win)
            vim.cmd('enew!')  -- Limpiar
            M.markdown_preview()
            vim.cmd('wincmd p')  -- Volver a ventana anterior
          end)
          break
        end
      end
    end
  })
end

-- Inicializar
function M.setup()
  M.setup_keymaps()
  M.setup_autocmds()
end

return M
