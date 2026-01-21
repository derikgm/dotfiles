return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({
        defaults = {
          path_display = { "smart" },
          file_ignore_patterns = {
            "node_modules",
            ".git",
            "target",
            "dist",
            "*.lock"
          }
        },
        pickers = {
          find_files = { theme = "dropdown" }
        }
      })

      local builtin = require("telescope.builtin")
      local keymap = vim.keymap

      keymap.set("n", "<C-f>", builtin.current_buffer_fuzzy_find, { desc = "Buscar en buffer" })
      keymap.set("n", "<M-C-L>", builtin.find_files, { desc = "Buscar archivos" })

      keymap.set("i", "<C-f>", function()
        vim.api.nvim_command("stopinsert")
        builtin.current_buffer_fuzzy_find()
      end, { desc = "Buscar en buffer" })

      keymap.set("i", "<M-C-L>", function()
        vim.api.nvim_command("stopinsert")
        builtin.find_files()
      end, { desc = "Buscar archivos" })

      -- keymap.set("n", "<M-C-L>", builtin.live_grep, { desc = "Buscar texto en archivos" })
      -- keymap.set("i", "<M-C-L>", function()
      --   vim.api.nvim_command("stopinsert")
      --   builtin.live_grep()
      -- end, { desc = "Buscar texto en archivos" })
    end
  }
}
