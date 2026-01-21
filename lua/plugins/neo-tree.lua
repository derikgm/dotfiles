return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  config = function()
    -- Configurar nvim-web-devicons
    require("nvim-web-devicons").setup({
      override = {
        js = { icon = "JS", cterm_color = "226", name = "JavaScript" },
        jsx = { icon = "JS", cterm_color = "226", name = "React" },
        c = { icon = "C", cterm_color = "33", name = "C" },
        h = { icon = "C", cterm_color = "33", name = "Header" },
        py = { icon = "PY", cterm_color = "81", name = "Python" },
        html = { icon = "</>", cterm_color = "196", name = "HTML" },
        json = { icon = "{}", cterm_color = "220", name = "Json" },
        css = { icon = "CSS", cterm_color = "129", name = "CSS" },
        cpp = { icon = "C++", cterm_color = "68", name = "Cpp" },
        java = { icon = "J", cterm_color = "167", name = "Java" },
        rs = { icon = "RS", cterm_color = "202", name = "Rust" },
        ts = { icon = "TS", cterm_color = "74", name = "TypeScript" },
        tsx = { icon = "TSX", cterm_color = "74", name = "TypeScriptReact" },
        default = { icon = "*", cterm_color = "246", name = "Default" }
      },
    })
    
    -- Configuración de Neo-tree CON MANEJO DE ERRORES
    require("neo-tree").setup({
      close_if_last_window = true,
      enable_diagnostics = false,
      filesystem = {
        follow_current_file = {
          enabled = true,
          leave_dirs_open = false,
        },
        hijack_netrw_behavior = "open_default",
        use_libuv_file_watcher = true,
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
          hide_by_name = {
            "node_modules",
            ".git",
            "thumbs.db",
            ".*.swp",        -- <-- IGNORAR archivos swap
            "*.swp"          -- <-- IGNORAR archivos swap
          },
        },
        
        icon = {
          folder_closed = "▶",
          folder_open = "▼",
          folder_empty = "▶",
          default = "*",
        },
        
       window = {
        mappings = {
          ["<CR>"] = function(state)
            local node = state.tree:get_node()
            if node.type == "file" then
              local cmd = "silent! edit " .. vim.fn.fnameescape(node.path)
              vim.cmd(cmd)
              vim.cmd("stopinsert")  -- ← Esto fuerza modo normal al abrir con Enter
            else
              require("neo-tree.sources.filesystem").toggle_directory(state)
            end
          end,
          
          ["<space>"] = "toggle_node",
          ["<C-f>"] = "filter_on_submit",
          ["<C-x>"] = "clear_filter",
          ["g?"] = "show_help",
          
          ["<2-LeftMouse>"] = function(state)
            local node = state.tree:get_node()
            if node.type == "file" then
              local ok = pcall(vim.cmd, "edit " .. vim.fn.fnameescape(node.path))
              if ok then
                vim.cmd("startinsert")  -- ← Esto mantiene modo inserción en doble clic
              else
                vim.cmd("echo 'Archivo con swap. Use :Neotree action=open_force'")
              end
            else
              require("neo-tree.sources.filesystem").toggle_directory(state)
            end
          end,
        }
      },      
              commands = {
          open_force = function(state)
            local node = state.tree:get_node()
            if node.type == "file" then
              vim.cmd("edit! " .. node.path)  -- ! fuerza sobre swap
            end
          end,
          
          open_terminal = function(state)
            local node = state.tree:get_node()
            local path = node.type == "directory" and node:get_id() or vim.fn.fnamemodify(node:get_id(), ":h")
            vim.cmd("terminal cd '" .. path .. "'")
          end
        }
      },
      
      buffers = {
        follow_current_file = { enabled = true },
        show_unloaded = true,
      },
      
      git_status = {
        window = {
          mappings = {
            ["A"] = "git_add_all",
            ["gu"] = "git_unstage_file",
            ["U"] = "git_unstage_all",
          }
        }
      },
      
      window = { width = 28 },
      
      default_component_configs = {
        icon = {
          folder_closed = "▶",
          folder_open = "▼",
          folder_empty = "▶",
          default = "*",
        },
      },
    })
    
   
      -- Colores para iconos
      vim.cmd([[
        hi NeoTreeFileIconJs   ctermfg=226
        hi NeoTreeFileIconC    ctermfg=33
        hi NeoTreeFileIconPy   ctermfg=81
        hi NeoTreeFileIcon     ctermfg=246
        hi NeoTreeFolderIcon   ctermfg=75
        hi NeoTreeFolderName   ctermfg=75
        hi NeoTreeFileName     ctermfg=255
        hi NeoTreeRootName     ctermfg=75
      ]])

      -- ===== NUEVO AUTOMÁTICO: Forzar modo normal al entrar en neo-tree =====
      vim.api.nvim_create_autocmd({"WinEnter", "BufWinEnter"}, {
        callback = function()
          local bufname = vim.api.nvim_buf_get_name(0)
          local ft = vim.bo.filetype
          -- Detecta si estamos en un buffer de neo-tree de varias formas
          if string.match(bufname, "neo%-tree") or ft == "neo-tree" or ft == "neo-tree-popup" then
            vim.cmd("stopinsert")
          end
        end,
      })

    -- Atajos globales MEJORADOS
    vim.keymap.set('n', '<leader>e', '<Cmd>Neotree focus<CR>', {desc = 'Enfocar neo-tree'})
    vim.keymap.set('n', '<leader>o', '<Cmd>Neotree reveal<CR>', {desc = 'Revelar archivo actual'})
    vim.keymap.set('n', '<C-n>', '<Cmd>Neotree toggle<CR>', {desc = 'Abrir/Cerrar explorador'})
    
    -- Atajo especial para forzar apertura ignorando swap
    vim.keymap.set('n', '<leader>E', function()
      vim.cmd('Neotree action=open_force')
    end, {desc = 'Forzar apertura (ignorar swap)'})
  end
}
