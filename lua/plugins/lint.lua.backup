return {
  {
    "mfussenegger/nvim-lint",
    config = function()
      local lint = require("lint")

      -- 1. CONFIGURAR QUÉ LINTER USAR PARA CADA TIPO DE ARCHIVO
      lint.linters_by_ft = {
        rust = { "cargo_check" },      -- Usa cargo check para Rust
        javascript = { "eslint_d" },    -- Usa eslint para JavaScript (más rápido)
        javascriptreact = { "eslint_d" },
        typescript = { "eslint_d" },    -- Usa eslint para TypeScript
        typescriptreact = { "eslint_d" },
        -- Si no tienes eslint, puedes usar:
        -- javascript = { "jshint" },
        -- typescript = { "tsc" }
      }

      -- 2. DEFINIR LINTER PERSONALIZADO PARA CARGO CHECK (Rust)
      -- Este es un linter simple que usa 'cargo check --quiet'
      lint.linters.cargo_check = {
        cmd = "cargo",
        args = { "check", "--quiet", "--message-format=json" },
        stdin = false, -- No lee desde stdin
        stream = "stdout", -- Lee desde stdout
        ignore_exitcode = true, -- Importante: cargo check devuelve error si hay problemas
        parser = function(output, bufnr)
          local diags = {}
          -- Parsear salida JSON de cargo check (simplificado)
          for _, line in ipairs(vim.split(output, "\n")) do
            if line ~= "" then
              local ok, data = pcall(vim.json.decode, line)
              if ok and data.reason == "compiler-message" then
                local msg = data.message
                table.insert(diags, {
                  lnum = (msg.spans[1] and msg.spans[1].line_start and msg.spans[1].line_start - 1) or 0,
                  col = (msg.spans[1] and msg.spans[1].column_start and msg.spans[1].column_start - 1) or 0,
                  message = msg.rendered or msg.message,
                  severity = vim.diagnostic.severity.ERROR,
                  source = "cargo check",
                })
              end
            end
          end
          return diags
        end,
      }

      -- 3. DEFINIR LINTER PARA ESLINT (JavaScript/TypeScript)
      lint.linters.eslint_d = {
        cmd = "/home/Derik/.npm-global/bin/eslint_d", -- <--- RUTA ABSOLUTA

        args = { "--format", "json", "--stdin", "--stdin-filename", "$FILENAME" },
        stdin = true, -- Envía el contenido del archivo a eslint
        stream = "stdout",
        parser = function(output)
          local diags = {}
          local ok, data = pcall(vim.json.decode, output)
          if ok and data[1] then
            for _, msg in ipairs(data[1].messages) do
              table.insert(diags, {
                lnum = (msg.line or 1) - 1,
                col = (msg.column or 1) - 1,
                end_lnum = (msg.endLine or msg.line or 1) - 1,
                end_col = (msg.endColumn or msg.column or 1) - 1,
                message = msg.message .. " (" .. msg.ruleId .. ")",
                severity = msg.severity == 2 and vim.diagnostic.severity.ERROR
                  or vim.diagnostic.severity.WARN,
                source = "eslint",
              })
            end
          end
          return diags
        end,
      }

      -- 4. CONFIGURAR AUTO-EJECUCIÓN DEL LINTER
      -- Se ejecuta al guardar (BufWritePost) y después de 500ms de inactividad (CursorHold)
      vim.api.nvim_create_autocmd({ "BufWritePost", "CursorHold" }, {
        callback = function()
          lint.try_lint()
        end,
      })

      -- 5. CREAR COMANDO MANUAL PARA EJECUTAR LINTER
      vim.api.nvim_create_user_command("Lint", function()
        lint.try_lint()
      end, {})

      print("✅ nvim-lint configurado. Usa :Lint para ejecutar manualmente.")
    end
  }
}
