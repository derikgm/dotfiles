-- Modo normal: Alt + flechas (mover línea)
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Mover línea abajo" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Mover línea arriba" })

-- Modo insert: Alt + flechas (mover línea SIN salir de insert)
vim.keymap.set("i", "<A-Down>", "<Esc>:m .+1<CR>==gi", { desc = "Mover línea abajo (insert)" })
vim.keymap.set("i", "<A-Up>", "<Esc>:m .-2<CR>==gi", { desc = "Mover línea arriba (insert)" })

-- Modo visual: Alt + flechas (mover selección)
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Mover selección abajo" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Mover selección arriba" })

-- Refresh (recargar configuración)
-- Recargar configuración en cualquier modo
vim.keymap.set({"n", "i"}, "<A-r>", "<Esc>:source $MYVIMRC<CR>:echo 'Config recargada'<CR>", {desc = "Recargar configuración"})

-- Recargar solo el archivo actual (como :so %)
vim.keymap.set({"n", "i"}, "<A-r>", ":so %")

-- O si prefieres mantener el "source":
-- vim.keymap.set({"n", "i"}, "<A-r>", "<Esc>:source %<CR>:echo 'Archivo actual recargado'<CR>")
