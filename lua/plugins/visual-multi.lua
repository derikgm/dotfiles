return {
  {
    "mg979/vim-visual-multi",
    branch = "master",
    config = function()
      vim.g.VM_maps = {
        -- Cambia TODOS los atajos principales de <C-n> a <C-m>
        ["Find Under"] = "<C-m>",           -- Nuevo: Ctrl+m para seleccionar siguiente coincidencia
        ["Find Subword Under"] = "<C-m>",   -- Nuevo: Ctrl+m para palabra parcial
        ["Select All"] = "<C-A-m>",         -- Nuevo: Ctrl+Alt+m para seleccionar todas
        
        -- Atajos para añadir cursores (usa los que sabes que funcionan)
        ["Add Cursor Up"] = "↑",     -- Alt+Shift+FlechaArriba
        ["Add Cursor Down"] = "<M-O>b", -- Alt+Shift+FlechaAbajo
      }
      vim.g.VM_theme = "purplegray"
    end
  }
}
