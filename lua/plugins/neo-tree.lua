return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  config = function()
    require("nvim-web-devicons").setup({})

 -- FUNCIÓN PERSONALIZADA: Abre archivo y va a modo Insert (SIN cerrar el árbol)
      local function open_file_and_insert(state)
        local node = state.tree:get_node()
        if node and node.type == "file" then
          -- 1. Abre el archivo (sin cerrar Neo-tree)
          vim.cmd("edit " .. vim.fn.fnameescape(node.path))
          -- 2. Cambia a modo Insert
          vim.cmd("startinsert")
        elseif node then
          -- Si es una carpeta, usa la acción por defecto para expandirla
          require("neo-tree.sources.filesystem").toggle_directory(state)
        end
      end   require("neo-tree").setup({
            
      close_if_last_window = true,
      enable_diagnostics = false,
      window = { width = 28 },
      filesystem = {
        follow_current_file = { enabled = true },
        hijack_netrw_behavior = "open_default",
        filtered_items = {
          visible = true,
          hide_by_name = { "node_modules", ".git", ".*.swp", "*.swp" }
        },
        -- MAPEOS DENTRO DE LA VENTANA DE NEO-TREE
        window = {
          mappings = {
            ["<CR>"] = open_file_and_insert,        -- Enter
            ["<2-LeftMouse>"] = open_file_and_insert, -- Doble clic (CORREGIDO)
            ["o"] = open_file_and_insert,           -- Tecla 'o' también (opcional)
          }
        }
      },
      buffers = { follow_current_file = { enabled = true } },
      git_status = {
        window = {
          mappings = {
            ["A"] = "git_add_all",
            ["gu"] = "git_unstage_file",
            ["U"] = "git_unstage_all"
          }
        }
      },
      default_component_configs = {
        icon = {
          folder_closed = "▶",
          folder_open = "▼",
          folder_empty = "▶",
          default = "*",
          icon_size = 18
        }
      }
    })

    -- AUTOCMD: Siempre entra al árbol en modo Normal
    vim.api.nvim_create_autocmd({"WinEnter", "BufWinEnter"}, {
      callback = function()
        local bufname = vim.api.nvim_buf_get_name(0)
        local ft = vim.bo.filetype
        if string.match(bufname, "neo%-tree") or ft == "neo-tree" or ft == "neo-tree-popup" then
          vim.cmd("stopinsert")
        end
      end,
    })

    -- Atajos globales
    vim.keymap.set('n', '<C-t>', '<Cmd>Neotree toggle<CR>', {desc = 'Abrir/Cerrar explorador'})
    vim.keymap.set('n', '<leader>e', '<Cmd>Neotree focus<CR>', {desc = 'Enfocar neo-tree'})
    vim.keymap.set('n', '<leader>o', '<Cmd>Neotree reveal<CR>', {desc = 'Revelar archivo actual'})
  end
}
