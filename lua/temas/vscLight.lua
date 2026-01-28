vim.cmd([[
  " VSCode Light Theme - 256 colors adaptation
  " ===========================================
  
  " FONDO Y TEXTO BASE (INVERTIDOS respecto a dark)
  hi Normal       ctermfg=235 ctermbg=255  " Texto oscuro sobre fondo blanco
  hi Comment      ctermfg=242              " Comentarios grises (igual que dark)
  
  " ELEMENTOS DE CÓDIGO (ajustados para fondo claro)
  hi String       ctermfg=166              " Strings naranja más intenso
  hi Number       ctermfg=28               " Números verde oscuro
  hi Function     ctermfg=94               " Funciones marrón-anaranjado
  hi Keyword      cterm=bold ctermfg=21    " Keywords azul oscuro
  hi Type         ctermfg=26               " Tipos azul marino
  hi Constant     ctermfg=90               " Constantes púrpura
  hi Identifier   ctermfg=16               " Variables negro
  hi Delimiter    ctermfg=88               " Delimitadores rojo oscuro
  hi Special      ctermfg=125              " Caracteres especiales rosa oscuro
  hi Noise        cterm=bold ctermfg=88    " Otros delimitadores
  
  " JAVASCRIPT ESPECÍFICO (ajustado para light)
  hi jsNoise                ctermfg=88     " el ;
  hi jsIdentifier           ctermfg=16     " Variables negro
  hi jsVariableDef         ctermfg=16     " Declaraciones let/const/var
  hi jsOperator            ctermfg=88     " Operadores rojo oscuro
  hi jsTemplateBraces      ctermfg=26     " expresión de template azul
  hi jsFunction            ctermfg=94     " Funciones marrón-anaranjado
  hi jsFuncName           ctermfg=94     " Nombres de función
  hi jsArrowFunction      ctermfg=88     " Arrow functions rojo oscuro
  hi jsNumber              ctermfg=28     " Números verde oscuro
  hi jsString              ctermfg=166    " Strings naranja intenso
  hi jsTemplateString     ctermfg=166    " Template strings
  hi jsKeyword             cterm=bold ctermfg=21    " if, else, return (azul oscuro)
  hi jsStorageClass        cterm=bold ctermfg=21    " var, let, const, class
  hi jsFunctionKey         ctermfg=94     " Métodos de objeto
  hi jsThis                ctermfg=21     " this azul oscuro
  hi jsNull                ctermfg=90     " null, undefined púrpura
  hi jsBoolean             ctermfg=90     " true, false púrpura
  hi jsObjectKey           ctermfg=166    " Claves de objeto naranja
  hi jsImport              cterm=bold ctermfg=21    " import, export azul oscuro
  hi jsExport              cterm=bold ctermfg=21    " export azul oscuro
  hi jsModuleKeywords      cterm=bold ctermfg=21    " from, as azul oscuro
  hi jsClassKeyword        cterm=bold ctermfg=21    " class, extends azul oscuro
  hi jsReturn              cterm=bold ctermfg=21    " return azul oscuro
  hi jsFuncParens          cterm=bold ctermfg=88   " Paréntesis de función rojo oscuro
  
  " ELEMENTOS DE INTERFAZ (ajustados para fondo claro)
  hi CursorLine   ctermbg=254 cterm=none           " Línea actual gris muy claro
  hi LineNr       ctermfg=242 ctermbg=255          " Números de línea gris sobre blanco
  hi CursorLineNr ctermfg=238 ctermbg=254          " Número de línea actual gris oscuro
  hi Visual       ctermbg=153                      " Selección visual azul claro
  hi Search       ctermfg=255 ctermbg=214          " Búsqueda naranja sobre blanco
  hi IncSearch    ctermfg=255 ctermbg=214          " Búsqueda incremental
  hi MatchParen   ctermfg=16  ctermbg=228          " Paréntesis coincidente amarillo claro
  hi Folded       ctermfg=242 ctermbg=254          " Plegado de código gris claro
  
  " BARRA DE ESTADO
  hi StatusLine   ctermfg=255 ctermbg=238 cterm=bold  " Barra oscura con texto blanco
  hi StatusLineNC ctermfg=246 ctermbg=252             " Barra inactiva gris claro
  
  " PESTAÑAS
  hi TabLine      ctermfg=242 ctermbg=252
  hi TabLineSel   ctermfg=255 ctermbg=238 cterm=bold
  hi TabLineFill  ctermbg=255
  
  " SIGNOS Y MARCAS
  hi SignColumn   ctermbg=255
  hi ColorColumn  ctermbg=254                     " Columna límite gris muy claro
  
  " DIFERENCIAS Y COMPARACIÓN
  hi DiffAdd      ctermfg=22  ctermbg=194         " Verde claro para adiciones
  hi DiffChange   ctermfg=94  ctermbg=230         " Amarillo claro para cambios
  hi DiffDelete   ctermfg=52  ctermbg=224         " Rojo claro para eliminaciones
  hi DiffText     ctermfg=16  ctermbg=230         " Texto de diff negro sobre amarillo
  
  " POPUPS Y MENÚS
  hi Pmenu        ctermfg=235 ctermbg=252         " Texto oscuro sobre fondo gris claro
  hi PmenuSel     ctermfg=255 ctermbg=33          " Selección azul con texto blanco
  hi PmenuSbar    ctermbg=250
  hi PmenuThumb   ctermbg=240
  
  " ERRORES Y ADVERTENCIAS
  hi Error        ctermfg=160 ctermbg=224         " Rojo sobre fondo rojo claro
  hi ErrorMsg     ctermfg=160 ctermbg=224
  hi WarningMsg   ctermfg=94  ctermbg=230         " Naranja sobre amarillo claro
  hi Todo         ctermfg=16  ctermbg=228 cterm=bold " Notas negro sobre amarillo
  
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
  
  " Configuración extra para mejor visibilidad en light mode
  hi! link NonText          Comment
  hi! link SpecialKey       Comment
  hi! link Whitespace       Comment
]])
