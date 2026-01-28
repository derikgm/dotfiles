vim.cmd([[
  " Fondo oscuro característico de Monokai
  hi Normal      ctermfg=253 ctermbg=234

  " Paleta principal inspirada en Monokai
  hi Comment     ctermfg=102  " Gris
  hi String      ctermfg=186  " Amarillo crema
  hi Number      ctermfg=141  " Lavanda
  hi Function    ctermfg=148  " Verde lima
  hi Keyword     ctermfg=197  " Rosa rojizo (cercano al rojo brillante)
  hi Type        ctermfg=81   " Cian brillante
  hi Constant    ctermfg=141  " Lavanda
  hi Identifier  ctermfg=222  " Marfil

  " OPERADORES en ROJO BRILLANTE (tu petición)
  hi Operator    ctermfg=196
  hi Delimiter   ctermfg=196

  " Ajustes de interfaz al estilo Monokai
  hi CursorLine  ctermbg=236  cterm=none
  hi LineNr      ctermfg=243  ctermbg=234
  hi Visual      ctermbg=238
]])
