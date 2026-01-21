local M = {}

M.setup_alternative_keys = function()
  local map = vim.keymap.set
  
  -- ===== MOVIMIENTO PALABRA A PALABRA =====
  -- Usa Alt+flechas en lugar de Ctrl+flechas
  map("n", "<M-Left>", "b", { desc = "Palabra anterior" })
  map("n", "<M-Right>", "w", { desc = "Palabra siguiente" })
  map("i", "<M-Left>", "<C-o>b", { desc = "Palabra anterior (insert)" })
  map("i", "<M-Right>", "<C-o>w", { desc = "Palabra siguiente (insert)" })
  map("v", "<M-Left>", "b", { desc = "Extender a palabra anterior" })
  map("v", "<M-Right>", "w", { desc = "Extender a palabra siguiente" })
  
  -- ===== SELECCIÓN CARÁCTER A CARÁCTER =====
  -- Usa Alt+Shift+flechas
  map("n", "<M-S-Left>", "v<Left>", { desc = "Seleccionar carácter izquierdo" })
  map("n", "<M-S-Right>", "v<Right>", { desc = "Seleccionar carácter derecho" })
  map("v", "<M-S-Left>", "<Left>", { desc = "Extender selección izquierda" })
  map("v", "<M-S-Right>", "<Right>", { desc = "Extender selección derecha" })
  
  -- ===== SELECCIÓN PALABRA A PALABRA =====
  -- Ctrl+Alt+flechas (si urxvt no captura esto)
  map("n", "<C-M-Left>", "vabaw", { desc = "Seleccionar palabra izquierda" })
  map("n", "<C-M-Right>", "vaw", { desc = "Seleccionar palabra derecha" })
  map("v", "<C-M-Left>", "abaw", { desc = "Extender a palabra izquierda" })
  map("v", "<C-M-Right>", "aw", { desc = "Extender a palabra derecha" })
  
  -- ===== ATAJOS EXTRA =====
  -- Home/End para inicio/fin de línea
  map("n", "<Home>", "0", { desc = "Inicio de línea" })
  map("n", "<End>", "$", { desc = "Fin de línea" })
  map("i", "<Home>", "<C-o>0", { desc = "Inicio de línea (insert)" })
  map("i", "<End>", "<C-o>$", { desc = "Fin de línea (insert)" })
  
  -- Ctrl+Home/End para inicio/fin de archivo
  map("n", "<C-Home>", "gg", { desc = "Inicio de archivo" })
  map("n", "<C-End>", "G", { desc = "Fin de archivo" })
  
  print("✅ Atajos alternativos configurados:")
  print("   • Alt+flechas = mover palabra a palabra")
  print("   • Alt+Shift+flechas = seleccionar carácter a carácter")
  print("   • Ctrl+Alt+flechas = seleccionar palabra a palabra")
end

-- Función para detectar qué atajos funcionan
M.detect_keys = function()
  print("=== PRUEBA DE TECLAS ===")
  print("1. Presiona Alt+← (debe mover a palabra anterior)")
  print("2. Presiona Alt+Shift+← (debe seleccionar carácter)")
  print("3. Presiona Ctrl+Alt+← (debe seleccionar palabra)")
  print("4. Presiona Home/End (debe ir a inicio/fin de línea)")
  print("========================")
  
  -- Mapeos temporales para debug
  vim.cmd([[
    inoremap <silent> <M-Left> <Cmd>echo "Alt+Left recibido"<CR>
    inoremap <silent> <M-S-Left> <Cmd>echo "Alt+Shift+Left recibido"<CR>
    inoremap <silent> <C-M-Left> <Cmd>echo "Ctrl+Alt+Left recibido"<CR>
  ]])
end

return M
