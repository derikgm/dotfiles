-- ============================================
-- SWITCH DE TEMAS VSCode Light/Dark
-- ============================================

local M = {}

-- Configuración
local CONFIG = {
    dark_theme = 'vscDark',
    light_theme = 'vscLight'
}

-- ========== FUNCIONES INTERNAS ==========
        
-- Cargar tema directamente desde archivo
local function load_theme(theme_name)
    -- Construir ruta completa
    local theme_path = vim.fn.stdpath('config') .. '/lua/temas/' .. theme_name .. '.lua'
    
    -- Limpiar cache de colorscheme
    vim.cmd('colorscheme default')
    vim.cmd('highlight clear')
    
    -- Cargar archivo usando source de Vim (más confiable que require)
    vim.cmd('source ' .. theme_path)
    
    return true
end

-- Detectar tema actual
local function detect_current_theme()
    local current = vim.o.background
    if current == 'light' or current == 'dark' then
        return current
    end
    
    -- Fallback a oscuro
    return 'dark'
end

-- ========== FUNCIONES PÚBLICAS ==========

-- Cargar tema Light
M.load_light = function()
    load_theme(CONFIG.light_theme)
    vim.o.background = 'light'
    vim.notify('☀️  Tema Light activado', vim.log.levels.INFO)
end

-- Cargar tema Dark
M.load_dark = function()
    load_theme(CONFIG.dark_theme)
    vim.o.background = 'dark'
    vim.notify('🌙 Tema Dark activado', vim.log.levels.INFO)
end

-- Alternar entre Light/Dark
M.toggle = function()
    local current = detect_current_theme()
    
    if current == 'light' then
        M.load_dark()
    else
        M.load_light()
    end
end

-- Estado actual del tema
M.status = function()
    local current = detect_current_theme()
    local msg = current == 'light' and '☀️  Tema Light' or '🌙 Tema Dark'
    vim.notify(msg, vim.log.levels.INFO)
    return current
end

-- ========== CONFIGURAR ATAJOS ==========

M.setup_keymaps = function()
    vim.keymap.set('n', 'T', M.toggle, {
        desc = 'Alternar tema light/dark',
        silent = true,
        noremap = true
    })
    
    vim.keymap.set('n', '<leader>tl', M.load_light, {
        desc = 'Cargar tema Light',
        silent = true
    })
    
    vim.keymap.set('n', '<leader>td', M.load_dark, {
        desc = 'Cargar tema Dark',
        silent = true
    })
    
    vim.keymap.set('n', '<leader>ts', M.status, {
        desc = 'Estado del tema',
        silent = true
    })
end

-- ========== INICIALIZACIÓN ==========

local function auto_init()
    M.setup_keymaps()
    
    -- Cargar tema oscuro por defecto
    vim.schedule(function()
        M.load_dark()
    end)
end

auto_init()

return M
