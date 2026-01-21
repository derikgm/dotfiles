return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    local autopairs = require("nvim-autopairs")
    local Rule = require('nvim-autopairs.rule')
    local cond = require('nvim-autopairs.conds')
    
    autopairs.setup({
      -- Configuración básica
      disable_filetype = { "TelescopePrompt", "neo-tree" },
      check_ts = true, -- Usa treesitter
      ts_config = {
        lua = {'string'}, -- No empareja en strings de lua
        javascript = {'template_string'}, -- No empareja en template strings de JS
      },
      fast_wrap = {
        map = '<M-e>', -- Alt+e para envolver rápido (opcional)
        chars = { '{', '[', '(', '"', "'" },
        pattern = [=[[%'%"%>%]%)%}%,]]=],
        end_key = '$',
        keys = 'qwertyuiopzxcvbnmasdfghjkl',
        check_comma = true,
        highlight = 'Search',
        highlight_grey='Comment'
      },
    })
    
    -- Reglas personalizadas para JavaScript/TypeScript
    -- Cierra automáticamente la plantilla de JS con backtick `
    autopairs.add_rule(Rule("`", "`", "javascript"))
    autopairs.add_rule(Rule("`", "`", "typescript"))
    autopairs.add_rule(Rule("`", "`", "javascriptreact"))
    autopairs.add_rule(Rule("`", "`", "typescriptreact"))
    
    -- Para escribir '->' en JS sin que cierre
    autopairs.add_rule(Rule("%(.*%)%s*%=>$", " {  }", { "javascript", "typescript", "javascriptreact", "typescriptreact" })
      :use_regex(true)
      :set_end_pair_length(2))

    -- En lua/plugins/autopairs.lua (después de tu configuración actual)
    local function setup_visual_wrap()
      -- Mapear teclas en modo visual
      local function visual_wrap(char_open, char_close)
        char_close = char_close or char_open
        
        -- Guardar registro original
        local original_register = vim.fn.getreg('"')
        local original_register_type = vim.fn.getregtype('"')
        
        -- Copiar selección
        vim.cmd('normal! y')
        local selected_text = vim.fn.getreg('"')
        
        -- Reemplazar con texto envuelto
        vim.fn.setreg('"', char_open .. selected_text .. char_close)
        vim.cmd('normal! gvp')
        
        -- Restaurar registro
        vim.fn.setreg('"', original_register, original_register_type)
        
        -- Mover cursor dentro de las comillas
        vim.cmd('normal! h')
      end
      
      -- Atajos directos
      vim.keymap.set('v', '"', function() visual_wrap('"') end, { desc = 'Wrap with "' })
      vim.keymap.set('v', "'", function() visual_wrap("'") end, { desc = "Wrap with '" })
      vim.keymap.set('v', '`', function() visual_wrap('`') end, { desc = 'Wrap with `' })
      vim.keymap.set('v', '(', function() visual_wrap('(', ')') end, { desc = 'Wrap with ()' })
      vim.keymap.set('v', '{', function() visual_wrap('{', '}') end, { desc = 'Wrap with {}' })
      vim.keymap.set('v', '[', function() visual_wrap('[', ']') end, { desc = 'Wrap with []' })
      
      -- Atajo especial: wrap con comillas y agregar ${} para template strings en JS
      vim.keymap.set('v', 'S', function() 
        local filetype = vim.bo.filetype
        if filetype == 'javascript' or filetype == 'typescript' or filetype == 'javascriptreact' or filetype == 'typescriptreact' then
          visual_wrap('${', '}')
        else
          visual_wrap('`', '`')
        end
      end, { desc = 'Wrap with template string or backticks' })
    end

    -- Llamar a la función después de configurar autopairs
    setup_visual_wrap()
  end
}
