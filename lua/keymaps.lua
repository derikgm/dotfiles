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
vim.keymap.set({'n', 'v'}, '<C-i>', 'k', { desc = 'Párrafo arriba (como Ctrl+↑)' })
vim.keymap.set({'n', 'v'}, '<C-k>', 'j', { desc = 'Párrafo abajo (como Ctrl+↓)' })

-- 2. Mismo comportamiento en modo INSERTAR (muy útil)
vim.keymap.set('i', '<C-l>', '<C-o>w', { desc = 'Siguiente palabra en Insertar' })
vim.keymap.set('i', '<C-j>', '<C-o>b', { desc = 'Palabra anterior en Insertar' })
vim.keymap.set('i', '<C-i>', '<C-o>k', { desc = 'Párrafo arriba en Insertar' })
vim.keymap.set('i', '<C-k>', '<C-o>j', { desc = 'Párrafo abajo en Insertar' })

-- ============================================
-- BONUS: Selección con Shift (Visual fácil)
-- ============================================
-- Convierte Shift+J/K/L/H en iniciar selección visual y mover
vim.keymap.set('n', '<S-h>', 'v<Left>', { desc = 'Seleccionar carácter izquierdo' })
vim.keymap.set('n', '<S-l>', 'v<Right>', { desc = 'Seleccionar carácter derecho' })
vim.keymap.set('n', '<S-k>', 'v<Up>', { desc = 'Seleccionar hacia arriba' })
vim.keymap.set('n', '<S-j>', 'v<Down>', { desc = 'Seleccionar hacia abajo' })

-- ============================================
-- BONUS EXTREMO: Reemplazo total de Ctrl+Shift+Flechas
-- ============================================
-- Usa Ctrl+Shift+H/L para seleccionar por palabras
vim.keymap.set('n', '<C-S-h>', 'vabaw', { desc = 'Seleccionar palabra izquierda' })
vim.keymap.set('n', '<C-S-l>', 'vaw', { desc = 'Seleccionar palabra derecha' })
vim.keymap.set('v', '<C-S-h>', 'abaw', { desc = 'Extender a palabra izquierda' })
vim.keymap.set('v', '<C-S-l>', 'aw', { desc = 'Extender a palabra derecha' })

-- ============================================
-- NOTA: Preservamos Ctrl+i y Ctrl+o (saltos en historial)
-- ============================================
-- Ctrl+i = saltar ADELANTE en jumplist
-- Ctrl+o = saltar ATRÁS en jumplist (útil para volver)

-- 2. Movimiento entre ventanas (SPLITS) se reasigna a LIDER + h/j/k/l
--    Como tu líder es ';', presionar ';h' te moverá a la izquierda, etc.
vim.keymap.set('n', '<leader>h', '<C-w>h', { desc = 'Mover a ventana IZQUIERDA' })
vim.keymap.set('n', '<leader>j', '<C-w>j', { desc = 'Mover a ventana ABAJO' })
vim.keymap.set('n', '<leader>k', '<C-w>k', { desc = 'Mover a ventana ARRIBA' })
vim.keymap.set('n', '<leader>l', '<C-w>l', { desc = 'Mover a ventana DERECHA' })

-- 3. (BONUS) Para cerrar la ventana actual rápidamente
vim.keymap.set('n', '<leader>q', '<C-w>c', { desc = 'Cerrar ventana actual' })

vim.keymap.set('i', 'C-,', '<Esc>', {desc = 'salir a modo normal con C-,'})



