-- Configuracion basica
vim.opt.termguicolors = false  -- Desactiva true color
vim.cmd('set t_Co=256')        -- Fuerza 256 colores
vim.cmd('syntax enable')       -- Habilita sintaxis

-- Cargar configuraciones separadas
require('settings')
require('keymaps')
require('keymaps-terminal')
require('my-keymaps')

vim.g.mapleader = ";"
vim.g.maplocalleader = ";"

-- INSTALAR EL GESTOR DE PLUGINS (LAZY.NVIM)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Configurar y cargar plugins DESDE UN ARCHIVO SEPARADO
require("lazy").setup("plugins") -- Esto busca ~/.config/nvim/lua/plugins/init.lua

-- ============================================
-- CONFIGURACIÓN MANUAL DE COLORES (SIN PLUGINS)
-- ============================================

vim.cmd('syntax enable')
vim.cmd('colorscheme default')

require('switch')

-- Guardado y archivos SWAP, establecer en RAM
vim.opt.swapfile = true          -- Activar protección
vim.opt.directory = "/tmp/nvim-swap//"  -- ¡EN RAM!
vim.opt.backup = false           -- No crear backups (~)
vim.opt.undofile = true          -- Historial DE cambios SÍ
vim.opt.undodir = "/tmp/nvim-undo//"  -- ¡También en RAM!
vim.opt.writebackup = false      -- No backup antes de escribir

-- Configuración básica de mouse (sin complicaciones)
vim.opt.mouse = "a"  -- Activa mouse básico

-- Configuración simple para asegurar compatibilidad
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    -- Solo asegurar mouse básico
    vim.opt.mouse = "a"
  end
})

