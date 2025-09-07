-- ~/.config/nvim/lua/plugins/lsp.lua
return {
    -- CONFIGURAÇÃO MANUAL (Mais controle)
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      -- Mapeia os servidores instalados pelo Mason para o lspconfig
      require("mason-lspconfig").setup({
        -- Lista de servidores que o Mason deve garantir que estejam instalados.
        -- Adicione outros servidores aqui, como "lua_ls" para Lua, "pyright" para Python, etc.
        ensure_installed = { "clangd" },
        ensure_installed = { "vtsls"},
        ensure_installed = { "omnisharp" }
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Importa o lspconfig
      local lspconfig = require("lspconfig")

      -- Importa o mason-lspconfig
      local mason_lspconfig = require("mason-lspconfig")

      -- Itera sobre os servidores que o `ensure_installed` instalou
      -- e chama a função de setup para cada um
      for _, server_name in ipairs(mason_lspconfig.get_installed_servers()) do
        lspconfig[server_name].setup({
          -- A função `on_attach` é chamada quando o LSP se conecta a um buffer.
          -- É o melhor lugar para criar seus atalhos de teclado (keymaps).
          on_attach = function(client, bufnr)
            local bufmap = function(keys, func, desc)
              vim.keymap.set('n', keys, func, { buffer = bufnr, noremap = true, silent = true, desc = desc })
            end

            -- Atalhos úteis do LSP
            bufmap('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
            bufmap('gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
            bufmap('K', vim.lsp.buf.hover, 'Hover Documentation')
            bufmap('gi', vim.lsp.buf.implementation, '[G]oto [I]mplementation')
            bufmap('<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')
            bufmap('<leader>wa', vim.lsp.buf.add_workspace_folder, '[W]orkspace [A]dd Folder')
            bufmap('<leader>wr', vim.lsp.buf.remove_workspace_folder, '[W]orkspace [R]emove Folder')
            bufmap('<leader>wl', function()
              print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
            end, '[W]orkspace [L]ist Folders')
            bufmap('<leader>D', vim.lsp.buf.type_definition, 'Type [D]efinition')
            bufmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
            bufmap('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')
            bufmap('gr', vim.lsp.buf.references, '[G]oto [R]eferences')
            bufmap('<leader>f', function() vim.lsp.buf.format { async = true } end, '[F]ormat')
          end,
        })
      end
    end,
  },
}
