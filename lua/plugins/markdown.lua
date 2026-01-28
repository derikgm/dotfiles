-- plugins/markdown.lua (VERSIÓN DEFINITIVA)
return {
  {
    "ellisonleao/glow.nvim",
    ft = "markdown",
    config = function()
      require("glow").setup({})
      
      -- Estado simple
      local preview_open = false
      
      -- FUNCIÓN PRINCIPAL: Abrir/cerrar preview
      local function toggle_glow_preview()
        local file = vim.fn.expand("%:p")
        if file == "" or not file:match("%.md$") then
          vim.notify("💾 Abre o guarda un archivo .md", vim.log.levels.WARN)
          return
        end
        
        vim.cmd("silent write")
        
        -- CERRAR si ya está abierto
        if preview_open then
          -- Buscar y cerrar ventana de terminal
          vim.cmd("wincmd l")  -- Intentar ir a la derecha
          if vim.bo.buftype == "terminal" then
            vim.cmd("bdelete!")  -- Cerrar buffer terminal
          else
            -- Si no es terminal, buscar en otras ventanas
            vim.cmd("wincmd w")  -- Siguiente ventana
            if vim.bo.buftype == "terminal" then
              vim.cmd("bdelete!")
            end
            vim.cmd("wincmd p")  -- Volver a ventana anterior
          end
          vim.cmd("wincmd h")  -- Asegurarse de estar en izquierda
          preview_open = false
          vim.notify("🔒 Preview cerrado")
          return
        end
        
        -- ABRIR NUEVO PREVIEW
        vim.cmd("botright vsplit")  -- Abre a la DERECHA
        
        -- Guardar ancho actual de Neovim
        local total_width = vim.o.columns
        
        -- Abrir glow directamente con :terminal
        vim.cmd("terminal glow -p -s dark '" .. file .. "'")
        
        -- Configurar tamaño (35% del ancho total)
        local preview_width = math.floor(total_width * 0.35)
        vim.cmd("vertical resize " .. preview_width)
        
        -- Salir del modo insertar
        vim.cmd("stopinsert")
        
        -- Volver a la ventana de edición
        vim.cmd("wincmd h")
        
        preview_open = true
        vim.notify("✅ Preview abierto a la derecha (" .. preview_width .. " columnas)")
      end
      
      -- FUNCIÓN PARA ACTUALIZAR: Método SUPER SEGURO
      local function update_glow_preview_safe()
        if not preview_open then
          vim.notify("⚠️  No hay preview activo", vim.log.levels.WARN)
          return
        end
        
        local file = vim.fn.expand("%:p")
        if file == "" then return end
        
        -- 1. Ir a la ventana de preview
        local current_win = vim.api.nvim_get_current_win()
        vim.cmd("wincmd l")  -- Derecha
        
        -- 2. Verificar que estamos en un terminal
        if vim.bo.buftype ~= "terminal" then
          vim.notify("❌ No se encontró el preview", vim.log.levels.ERROR)
          vim.cmd("wincmd h")
          return
        end
        
        -- 3. MÉTODO SEGURO: Ejecutar comando clear + glow dentro del terminal
        -- Enviar Ctrl+L para limpiar, luego ejecutar glow
        local chan = vim.b.terminal_job_id
        if chan then
          vim.api.nvim_chan_send(chan, "\014")  -- Ctrl+L = ASCII 12 = clear
          vim.api.nvim_chan_send(chan, "glow -p -s dark '" .. file .. "'\r")
        else
          -- Si no hay job_id, crear terminal nuevo
          vim.cmd("bdelete!")
          vim.cmd("terminal glow -p -s dark '" .. file .. "'")
        end
        
        -- 4. Salir del modo insertar si estamos en él
        if vim.fn.mode() == "i" or vim.fn.mode() == "t" then
          vim.cmd("stopinsert")
        end
        
        -- 5. Volver a la ventana de edición
        vim.api.nvim_set_current_win(current_win)
        
        vim.notify("🔄 Preview actualizado")
      end
      
      -- Mapear teclas
      vim.keymap.set("n", "<leader>gp", toggle_glow_preview,
        { desc = "Abrir/cerrar preview markdown (derecha)" })
      
      vim.keymap.set("n", "<leader>gu", update_glow_preview_safe,
        { desc = "Actualizar preview markdown (seguro)" })
      
      -- Actualización automática al guardar (OPCIONAL - descomenta si quieres)
      vim.api.nvim_create_autocmd("BufWritePost", {
        pattern = "*.md",
        callback = function()
          if preview_open then
            -- Pequeño retraso para asegurar guardado
            vim.defer_fn(update_glow_preview_safe, 100)
          end
        end
      })
    end
  }
}
