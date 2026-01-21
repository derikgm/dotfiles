return {
  {
    "mg979/vim-visual-multi",
    branch = "master",
    config = function()
      -- Configuración básica (opcional, los valores por defecto suelen ser buenos)
      vim.g.VM_maps = {
        ["Find Under"] = "<C-n>",           -- Ctrl+n para seleccionar siguiente coincidencia
        ["Find Subword Under"] = "<C-n>",   -- Mismo atajo para palabra parcial
        ["Select All"] = "<C-A-n>",         -- Ctrl+Alt+n para seleccionar todas las coincidencias
        ["Add Cursor Up"] = "<C-Up>",       -- Añadir cursor arriba (puede no funcionar en terminal)
        ["Add Cursor Down"] = "<C-Down>",   -- Añadir cursor abajo (puede no funcionar en terminal)
      }
      vim.g.VM_theme = "purplegray"         -- Tema de colores para los cursores (opcional)
    end
  }
}

-- Testenado cosistas
