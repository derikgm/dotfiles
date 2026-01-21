return {
  {
    "pangloss/vim-javascript",
    config = function()
      -- Mejora la sintaxis JS de Vim
      vim.g.javascript_plugin_jsdoc = 1
      vim.g.javascript_plugin_ngdoc = 1
      vim.g.javascript_plugin_flow = 1
      
      -- Forzar recarga de sintaxis
      vim.cmd('syntax enable')
    end
  }
}
