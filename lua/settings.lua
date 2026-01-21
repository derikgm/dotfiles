-- 2. OPCIONES BÁSICAS DE NEOVIM 
-- ---------------------------------------------
vim.opt.number = true           -- muestra números de línea
vim.opt.relativenumber = false  -- números relativos (cambia a true si te gusta)
vim.opt.tabstop = 2             -- 1 tab = 2 espacios (estándar en javascript/node.js)
vim.opt.shiftwidth = 2          -- sangría automática de 2 espacios
vim.opt.expandtab = true        -- convierte tabs en espacios (importante)
vim.opt.smartindent = true      -- indentación inteligente

-- Mejorar la búsqueda
vim.opt.hlsearch = true         -- Resalta resultados de búsqueda
vim.opt.incsearch = true        -- Muestra coincidencias mientras escribes
vim.opt.ignorecase = true       -- Ignora mayúsculas/minúsculas al buscar
vim.opt.smartcase = true        -- Respeta mayúsculas si las usas en la búsqueda

-- Mejorar la experiencia de scroll y visualización
vim.opt.scrolloff = 8           -- Mantiene 8 líneas de margen al hacer scroll
vim.opt.sidescrolloff = 8
vim.opt.signcolumn = "yes"      -- Muestra columna lateral para errores, Git, etc.
vim.opt.cursorline = true       -- Resalta la línea donde está el cursor (ayuda visual)
