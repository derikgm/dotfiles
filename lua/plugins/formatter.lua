return {
  "mhartington/formatter.nvim",
  config = function()
    require("formatter").setup({
      logging = false,
      filetype = {
        javascript = {
          function()
            return {
              exe = "prettier",
              args = { "--stdin-filepath", vim.fn.fnameescape(vim.api.nvim_buf_get_name(0)) },
              stdin = true,
            }
          end
        },
        typescript = {
          function()
            return {
              exe = "prettier",
              args = { "--stdin-filepath", vim.fn.fnameescape(vim.api.nvim_buf_get_name(0)) },
              stdin = true,
            }
          end
        },
        json = {
          function()
            return {
              exe = "prettier",
              args = { "--stdin-filepath", vim.fn.fnameescape(vim.api.nvim_buf_get_name(0)) },
              stdin = true,
            }
          end
        },
      }  -- <-- Esta llave cerraba filetype
    })   -- <-- Este paréntesis cerraba setup()
    
    -- Formatear al guardar
    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = { "*.js", "*.ts", "*.jsx", "*.tsx", "*.json" },
      callback = function()
        vim.cmd("FormatWrite")
      end,
    })
  end,
}
