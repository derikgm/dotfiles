return {
  'akinsho/toggleterm.nvim',
  version = "*",
  config = function()
    require("toggleterm").setup({
      -- Tamaño de la terminal (en % o píxeles si es flotante)
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return vim.o.columns * 0.4
        end
      end,
      -- Tu atajo: abrir/cerrar con C-\
      open_mapping = [[<c-\>]],
      -- También funciona en modo Insertar y en la terminal misma
      insert_mappings = true,
      terminal_mappings = true,
      -- Comportamiento de la terminal
      direction = 'horizontal', -- También prueba 'horizontal' o 'vertical'
      start_in_insert = true,
      close_on_exit = true,
      -- Estilo de ventana flotante (solo si direction='float')
      float_opts = {
        border = 'single', -- o 'double', 'shadow', 'curved'
        width = 100,
        height = 18,
        winblend = 10,
      },
    })
  end
}
