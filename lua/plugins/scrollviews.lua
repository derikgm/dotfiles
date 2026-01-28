return {
  {
    "dstein64/nvim-scrollview",
    config = function()
      require('scrollview').setup({
        excluded_filetypes = { 'neo-tree', 'NvimTree' },
        current_only = false,
        column = 999,
        base = 'window',
        winblend = 50,
        -- CORRECCIÓN: Usar esta opción para el ancho
        scrollview_column_width = 5,  -- Puedes probar 2, 4, 5...
        signs_on_startup = { 'diagnostics', 'search' }
      })
    end
  }
}
