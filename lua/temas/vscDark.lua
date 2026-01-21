vim.cmd([[
  " VSCode Dark Theme - 256 colors approximation
  " ============================================
  
  " FONDO Y TEXTO BASE
  hi Normal       ctermfg=255 ctermbg=235  " Texto gris claro sobre fondo oscuro
  hi Comment      ctermfg=242              " Comentarios grises
  
  " ELEMENTOS DE CÓDIGO
  hi String       ctermfg=180              " Strings naranja suave
  hi Number       ctermfg=120              " Numeros verdosos
  hi Function     ctermfg=221              " Funciones amarillo
  hi Keyword      cterm=bold ctermfg=81    " Keywords azul claro (if, else, return)
  hi Type         ctermfg=117              " Tipos azul cielo (String, Number, etc)
  hi Constant     ctermfg=183              " Constantes violeta claro (null, undefined)
  hi Identifier   ctermfg=255              " Variables blanco
  "hi Operator     ctermfg=210              " Operadores rojo claro
  hi Delimiter    ctermfg=210              " Delimitadores ( ) { } [ ]
  hi Special      ctermfg=218              " Caracteres especiales rosa
  hi Noise        cterm=bold ctermfg=210   " Otros delimitadores
  
  " JAVASCRIPT ESPECÍFICO (vim-javascript)
  hi jsNoise                ctermfg=210    " el ;
  hi jsIdentifier           ctermfg=255    " Variables
  hi jsVariableDef         ctermfg=255    " Declaraciones let/const/var
  hi jsOperator            ctermfg=210    " Operadores = + - * / % 
  hi jsTemplateBraces      ctermfg=32     " expresion de template
  hi jsFunction            ctermfg=221    " Funciones
  hi jsFuncName           ctermfg=221    " Nombres de función
  hi jsArrowFunction      ctermfg=210    " Arrow functions =>
  hi jsNumber              ctermfg=120    " Números
  hi jsString              ctermfg=180    " Strings
  hi jsTemplateString     ctermfg=180    " Template strings
  hi jsKeyword             cterm=bold ctermfg=81    " if, else, return, switch
  hi jsStorageClass        cterm=bold ctermfg=81    " var, let, const, class
  hi jsFunctionKey         ctermfg=221    " Métodos de objeto
  hi jsThis                ctermfg=81    " this
  hi jsNull                ctermfg=183    " null, undefined
  hi jsBoolean             ctermfg=183    " true, false
  hi jsObjectKey           ctermfg=180    " Claves de objeto
  hi jsImport              cterm=bold ctermfg=81    " import, export
  hi jsExport              cterm=bold ctermfg=81    " export
  hi jsModuleKeywords      cterm=bold ctermfg=81    " from, as
  hi jsClassKeyword        cterm=bold ctermfg=81    " class, extends
  hi jsReturn              cterm=bold ctermfg=81    " return
  hi jsFuncParens          cterm=bold ctermfg=210

  " ELEMENTOS DE INTERFAZ
  hi CursorLine   ctermbg=236 cterm=none           " Línea actual
  hi LineNr       ctermfg=242 ctermbg=235          " Números de línea
  hi CursorLineNr ctermfg=250 ctermbg=236          " Número de línea actual
  hi Visual       ctermbg=24                       " Selección visual
  hi Search       ctermfg=235 ctermbg=228          " Búsqueda amarillo
  hi IncSearch    ctermfg=235 ctermbg=228          " Búsqueda incremental
  hi MatchParen   ctermfg=51 ctermbg=238           " Paréntesis coincidente
  hi Folded       ctermfg=67 ctermbg=234           " Plegado de código
  
  " BARRA DE ESTADO
  hi StatusLine   ctermfg=255 ctermbg=238 cterm=bold
  hi StatusLineNC ctermfg=246 ctermbg=236
  
  " PESTAÑAS
  hi TabLine      ctermfg=246 ctermbg=236
  hi TabLineSel   ctermfg=255 ctermbg=238 cterm=bold
  hi TabLineFill  ctermbg=235
  
  " SIGNOS Y MARCAS
  hi SignColumn   ctermbg=235
  hi ColorColumn  ctermbg=236                     " Columna límite
  
  " DIFERENCIAS Y COMPARACIÓN
  hi DiffAdd      ctermfg=84  ctermbg=235
  hi DiffChange   ctermfg=215 ctermbg=235
  hi DiffDelete   ctermfg=196 ctermbg=235
  hi DiffText     ctermfg=226 ctermbg=235
  
  " POPUPS Y MENÚS
  hi Pmenu        ctermfg=250 ctermbg=238
  hi PmenuSel     ctermfg=255 ctermbg=24
  hi PmenuSbar    ctermbg=240
  hi PmenuThumb   ctermbg=250
  
  " ERRORES Y ADVERTENCIAS
  hi Error        ctermfg=196 ctermbg=235
  hi ErrorMsg     ctermfg=196 ctermbg=235
  hi WarningMsg   ctermfg=214 ctermbg=235
  hi Todo         ctermfg=226 ctermbg=235 cterm=bold
  
  " ENLACES PARA COMPATIBILIDAD
  hi link javaScriptIdentifier jsIdentifier
  hi link javaScriptOperator   jsOperator
  hi link javaScriptFunction   jsFunction
  hi link javaScriptNumber     jsNumber
  hi link javaScriptString     jsString
  hi link javaScriptKeyword    jsKeyword
  
  " Asegurar que todos los elementos tienen color
  hi! link jsGlobalObjects Type
  hi! link jsExceptions     Keyword
  hi! link jsFutureKeys     Keyword
]])
