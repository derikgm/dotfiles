-- Funcion de ayuda
-- Función que activa modo Visual y luego mueve
local function visual_select_move(motion)
    -- Obtener el modo actual
    local mode = vim.api.nvim_get_mode().mode
    
    -- Si NO estamos en modo Visual o Visual de línea/bloque...
    if not (mode == 'v' or mode == 'V' or mode == '^V') then
        -- Entrar en modo Visual de carácter (v)
        vim.cmd('normal! v')
    end
    
    -- Ejecutar el movimiento para expandir la selección
    vim.cmd('normal! ' .. motion)
end

-- Indentar selección
vim.keymap.set('v', '<Tab>', '>gv', { desc = 'Indentar selección' })
vim.keymap.set('v', '<S-Tab>', '<gv', { desc = 'Dedentar selección' })
vim.keymap.set('n', '>>', '>>_', { desc = 'Indentar línea' })
vim.keymap.set('n', '<<', '<<_', { desc = 'Dedentar línea' })

-- Cambiar el color del tema
vim.keymap.set('n', '<leader>tl', function()
    vim.cmd('colorscheme default')
    vim.cmd('source ~/.config/nvim/lua/temas/vscLight.lua')
    vim.o.background = 'light'
    print('Tema Light activado')
end, { desc = 'Light theme' })

vim.keymap.set('n', '<leader>td', function()
    vim.cmd('colorscheme default')
    vim.cmd('source ~/.config/nvim/lua/temas/vscDark.lua')
    vim.o.background = 'dark'
    print('Tema Dark activado')
end, { desc = 'Dark theme' })

-- Alternar con una sola tecla
vim.keymap.set('n', '<leader>tt', function()
    if vim.o.background == 'light' then
        vim.cmd('colorscheme default')
        vim.cmd('source ~/.config/nvim/lua/temas/vscDark.lua')
        vim.o.background = 'dark'
        print('🌙 Cambiado a Dark')
    else
        vim.cmd('colorscheme default')
        vim.cmd('source ~/.config/nvim/lua/temas/vscLight.lua')
        vim.o.background = 'light'
        print('☀️  Cambiado a Light')
    end
end, { desc = 'Toggle light/dark' })

-- Guardados y Crtl + ...
vim.keymap.set({'n', 'i', 'v'}, '<C-s>', '<Cmd>w<CR>', {desc = 'Guardar archivo'})

vim.keymap.set({'n', 'i', 'v'}, '<C-S-x>', '<Cmd>wqa<CR>', {desc = 'Guardar todos los archivos y salir'})

vim.keymap.set('n', '<C-S-s>', '<Cmd>wa<CR>', {desc = 'Guardar todos los archivos'})

-- Recargar configuración rápidamente
vim.keymap.set({'n', 'v'}, '<leader>r', '<cmd>source $MYVIMRC<CR>', { desc = 'Recargar configuración' })

-- Control C, X y V
vim.keymap.set({'n', 'v'}, '<C-c>', '"+y', {desc = 'Copiar al portapapeles'})
vim.keymap.set('n', '<C-v>', '"+p', {desc = 'Pegar desde el portapapeles'})
vim.keymap.set('v', '<C-v>', '"_d"+p', {desc = 'Pegar reemplazando selección'})
vim.keymap.set('i', '<C-v>', '<Esc>"+pa', {desc = 'Pegar en modo Insertar'})
vim.keymap.set('n', '<C-x>', '"+dd', {desc = 'Cortar línea al portapapeles'})
vim.keymap.set('v', '<C-x>', '"+d', {desc = 'Cortar selección al portapapeles'})

-- DESHACER con Ctrl-z (como en la mayoría de editores)
vim.keymap.set({'n', 'i', 'v'}, '<C-z>', '<Cmd>undo<CR>', {desc = 'Deshacer'})

-- REHACER con Ctrl-y (complemento de Ctrl-z)
vim.keymap.set({'n', 'i', 'v'}, '<C-y>', '<Cmd>redo<CR>', {desc = 'Rehacer'})

-- Seleccionar TODO el texto con Ctrl-a
vim.keymap.set({'n', 'i'}, '<C-a>', '<Esc>ggVG', {desc = 'Seleccionar todo el texto'})


-- ============================================
-- SISTEMA DE ATAJOS
-- ============================================

-- 1. Movimiento por PALABRAS 
vim.keymap.set({'n', 'v'}, '<C-l>', 'w', { desc = 'Siguiente palabra (como Ctrl+→)' })
vim.keymap.set({'n', 'v'}, '<C-j>', 'b', { desc = 'Palabra anterior (como Ctrl+←)' })

vim.keymap.set({'i'}, '<M-O>c', '<C-Right>', { desc = 'Siguiente palabra (como Ctrl+→)' })
vim.keymap.set({'i'}, '<M-O>d', '<C-Left>', { desc = 'Palabra anterior (como Ctrl+←)' })


-- ALTERNATIVA 1: Alt+Shift+Flecha (recomendado para terminales)
vim.keymap.set({'n', 'i'}, '<C-S-Right>', function() 
    if vim.api.nvim_get_mode().mode == 'i' then
        vim.cmd('stopinsert')
    end
    visual_select_move('w') 
end, {desc = 'Seleccionar siguiente palabra'})

vim.keymap.set({'n', 'i'}, '<C-S-Left>', function() 
    if vim.api.nvim_get_mode().mode == 'i' then
        vim.cmd('stopinsert')
    end
    visual_select_move('b') 
end, {desc = 'Seleccionar palabra anterior'})

--- Shift+Flecha para selección carácter a carácter (comportamiento clásico)
vim.keymap.set('n', '<S-Right>', 'vl', {desc = 'Seleccionar carácter a la derecha'})
vim.keymap.set('n', '<S-Left>', 'vh', {desc = 'Seleccionar carácter a la izquierda'})
vim.keymap.set('n', '<S-Down>', 'vj', {desc = 'Seleccionar línea abajo'})
vim.keymap.set('n', '<S-Up>', 'vk', {desc = 'Seleccionar línea arriba'})



-- Desde modo Insert también funciona
vim.keymap.set('i', '<S-Right>', '<Esc>vl', {desc = 'Seleccionar carácter a la derecha'})
vim.keymap.set('i', '<S-Left>', '<Esc>vh', {desc = 'Seleccionar carácter a la izquierda'})
vim.keymap.set('i', '<S-Down>', '<Esc>vj', {desc = 'Seleccionar línea abajo'})
vim.keymap.set('i', '<S-Up>', '<Esc>vk', {desc = 'Seleccionar línea arriba'})


-- ALTERNATIVA 2: Atajos con leader (siempre funcionan)
vim.keymap.set('n', '<leader>sw', function() visual_select_move('w') end, 
    {desc = 'Seleccionar siguiente palabra'})
vim.keymap.set('n', '<leader>sb', function() visual_select_move('b') end,
    {desc = 'Seleccionar palabra anterior'})

-- PLuss
vim.keymap.set('n', '<leader>q', '<C-w>c', { desc = 'Cerrar ventana actual' })
vim.keymap.set('i', 'C-,', '<Esc>', {desc = 'salir a modo normal con C-,'})

-- Función para duplicar línea SIN salir del modo Insert
local function duplicate_line_insert(direction)
    -- Obtener estado actual SIN cambiar modo
    local cursor_pos = vim.api.nvim_win_get_cursor(0)
    local current_line = cursor_pos[1] - 1  -- API usa índice 0
    local col_pos = cursor_pos[2]
    
    -- Obtener contenido de la línea actual
    local line_content = vim.api.nvim_buf_get_lines(0, current_line, current_line + 1, false)[1] or ''
    
    -- Determinar posición de inserción
    local insert_line = direction == 'down' and (current_line + 1) or current_line
    
    -- Insertar la línea duplicada
    vim.api.nvim_buf_set_lines(0, insert_line, insert_line, false, {line_content})
    
    -- Reposicionar cursor (en la misma posición relativa en la nueva línea)
    local new_line = direction == 'down' and (current_line + 1) or current_line
    vim.api.nvim_win_set_cursor(0, {new_line + 1, col_pos})
end

-- Mapeos DIRECTOS desde modo Insert (sin cambiar de modo)
vim.keymap.set('i', '<C-S-Down>', function() 
    duplicate_line_insert('down') 
end, {desc = 'Duplicar línea abajo (sin salir de Insert)'})

vim.keymap.set('i', '<C-S-Up>', function() 
    duplicate_line_insert('up') 
end, {desc = 'Duplicar línea arriba (sin salir de Insert)'})



--Para visual multi
--
-- Activar multicursor desde MODO NORMAL y VISUAL (ya con el nuevo atajo <C-m>)
-- No necesita mapeo extra, el plugin ya responde a <C-m> en estos modos.

-- Activar multicursor desde MODO INSERT (nuevo atajo <C-m>)
vim.keymap.set('i', '<C-m>', '<Esc><C-m>', { desc = 'Activar multicursor en palabra actual' })

-- (OPCIONAL) Atajos compuestos desde Insert: Activar y añadir cursor arriba/abajo
vim.keymap.set('i', '<C-A-Up>', '<Esc><C-m><A-S-Up>', { desc = 'Multicursor + cursor arriba' })
vim.keymap.set('i', '<C-A-Down>', '<Esc><C-m><A-S-Down>', { desc = 'Multicursor + cursor abajo' })
