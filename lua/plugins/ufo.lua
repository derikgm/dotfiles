return {
  "kevinhwang91/nvim-ufo",
  dependencies = {
    "kevinhwang91/promise-async",
  },
  event = "BufReadPost",
  
  init = function()
    -- Configuración básica de folds (SOLO lo esencial)
    vim.o.foldcolumn = "1"      -- Muestra columna de folds
    vim.o.foldlevel = 99        -- Abre todos los folds al inicio
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true
    
  
    -- Caracteres ASCII visibles
    vim.o.fillchars = [[fold: ,foldopen:-,foldsep:|,foldclose:+]]
  end,
  
  config = function()
    -- Cargar UFO primero
    require('ufo').setup({
      provider_selector = function()
        return { 'treesitter', 'indent' }
      end,
      
      -- MUY IMPORTANTE: Configurar el preview del fold
      preview = {
        win_config = {
          border = 'single',
          winhighlight = 'Normal:Folded',
        },
      },
      
      -- Texto virtual del fold (muestra contenido del fold)
      fold_virt_text_handler = function(virtText, lnum, endLnum, width, truncate)
        local newVirtText = {}
        local suffix = (' [+] %d líneas '):format(endLnum - lnum)
        local sufWidth = vim.fn.strdisplaywidth(suffix)
        local targetWidth = width - sufWidth
        local curWidth = 0
        
        -- Mantener el texto original del fold
        for _, chunk in ipairs(virtText) do
          local chunkText = chunk[1]
          local chunkWidth = vim.fn.strdisplaywidth(chunkText)
          if targetWidth > curWidth + chunkWidth then
            table.insert(newVirtText, chunk)
          else
            chunkText = truncate(chunkText, targetWidth - curWidth)
            local hlGroup = chunk[2]
            table.insert(newVirtText, {chunkText, hlGroup})
            chunkWidth = vim.fn.strdisplaywidth(chunkText)
            if curWidth + chunkWidth < targetWidth then
              suffix = suffix .. (' '):rep(targetWidth - curWidth - chunkWidth)
            end
            break
          end
          curWidth = curWidth + chunkWidth
        end
        
        -- Añadir el contador
        table.insert(newVirtText, {suffix, 'Comment'})
        return newVirtText
      end,
    })
    
    -- Configurar highlights (256 colores)
    vim.cmd([[
      highlight Folded ctermfg=245 ctermbg=236 cterm=italic
      highlight FoldColumn ctermfg=242 ctermbg=236
      highlight UfoFoldedEllipsis ctermfg=242 ctermbg=236
      highlight UfoFoldedBg ctermfg=245 ctermbg=236
    ]])
    
    -- ========== FUNCIONES PARA FOLDS ==========
    local M = {}
    
    -- Alternar fold bajo cursor (para modo Normal)
    M.toggle_fold = function()
      local line = vim.fn.line('.')
      
      -- Primero verificar si ESTAMOS DENTRO de un fold cerrado
      local fold_start = vim.fn.foldclosed(line)
      
      if fold_start ~= -1 then
        -- Estamos DENTRO de un fold cerrado → ABRIR
        vim.cmd('normal! zo')
        return
      end
      
      -- Si no estamos dentro de un fold, verificar si PODEMOS crear uno
      -- Usar za en lugar de zc porque za es más inteligente
      local success = pcall(vim.cmd, 'normal! za')
      
      if not success then
        -- Si no se puede plegar, mostrar mensaje amigable
        vim.notify('No hay fold disponible aquí', vim.log.levels.INFO, {
          title = 'Folds',
          timeout = 1000
        })
      end
    end
    
    -- Alternar fold para rango visual (para modo Visual)
    M.toggle_fold_visual = function()
      local start_line = vim.fn.line('v')
      local end_line = vim.fn.line('.')
      
      -- Asegurar que start_line <= end_line
      if start_line > end_line then
        start_line, end_line = end_line, start_line
      end
      
      -- Determinar si la mayoría de las líneas están plegadas
      local closed_count = 0
      for i = start_line, end_line do
        if vim.fn.foldclosed(i) ~= -1 then
          closed_count = closed_count + 1
        end
      end
      
      -- Si más de la mitad están cerradas, abrir; de lo contrario, cerrar
      if closed_count > (end_line - start_line) / 2 then
        vim.cmd(string.format('%d,%dfoldopen', start_line, end_line))
      else
        vim.cmd(string.format('%d,%dfoldclose', start_line, end_line))
      end
    end
    
    -- ========== CONFIGURAR ATAJOS ==========
    local function setup_keymaps()
      -- PRINCIPAL: Ctrl+d para plegar/desplegar en modo Normal
      vim.keymap.set('n', '<C-d>', M.toggle_fold, {
        desc = 'Alternar fold (plegar/desplegar)',
        silent = true,
        noremap = true
      })
      
      -- Ctrl+d en modo Visual para plegar/desplegar rango seleccionado
      vim.keymap.set('v', '<C-d>', M.toggle_fold_visual, {
        desc = 'Alternar folds en rango visual',
        silent = true,
        noremap = true
      })
      
      -- vim.keymap.set('i', '<C-d>', function()
      --   -- Salir del modo inserción
      --   vim.cmd('stopinsert')
      --   -- Ejecutar la función de UFO (versión correcta)
      --   require('ufo').toggleFold()  -- Nota: toggleFold (con F mayúscula)
      --   -- Volver al modo inserción
      --   vim.cmd('startinsert')
      -- end, {
      --   desc = 'Alternar fold y mantener modo inserción',
      --   silent = true,
      --   noremap = true
      -- })     
          
    vim.keymap.set('i', '<C-d>', function()
      local line = vim.api.nvim_win_get_cursor(0)[1]
      local cmd = vim.fn.foldlevel(line) > 0 and
                  (vim.fn.foldclosed(line) == -1 and "<C-o>zc" or "<C-o>zo") or
                  ""
      if cmd ~= "" then
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(cmd, true, true, true), "n", false)
      end
    end, {desc = 'Alternar fold', silent = true, noremap = true}    )


      -- Atajos tradicionales (como respaldo)
      vim.keymap.set('n', 'za', 'za', { desc = 'Alternar fold (tradicional)' })
      vim.keymap.set('n', 'zA', 'zA', { desc = 'Alternar fold recursivo' })
      vim.keymap.set('n', 'zR', 'zR', { desc = 'Abrir todos los folds' })
      vim.keymap.set('n', 'zM', 'zM', { desc = 'Cerrar todos los folds' })
      vim.keymap.set('n', 'zj', 'zj', { desc = 'Siguiente fold cerrado' })
      vim.keymap.set('n', 'zk', 'zk', { desc = 'Fold cerrado anterior' })
      
      -- Atajo extra: Fold por nivel (útil para estructuras grandes)
      vim.keymap.set('n', '<leader>zf', function()
        local level = vim.fn.input('Nivel de fold (1-9): ')
        if level ~= '' then
          vim.cmd('set foldlevel=' .. level)
        end
      end, { desc = 'Establecer nivel de fold' })
    end
    
    -- Esperar un poco y configurar atajos
    vim.defer_fn(setup_keymaps, 100)
    
    -- Asegurar que folds se creen correctamente
    vim.api.nvim_create_autocmd({ 'BufEnter', 'InsertLeave' }, {
      callback = function()
        if vim.bo.filetype ~= '' then
          vim.cmd('normal! zx')  -- Actualizar folds
        end
      end
    })
    
    print('✅ UFO configurado - Usa <C-d> para plegar/desplegar')
  end
}
