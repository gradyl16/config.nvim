return {
  { -- LSP Configuration & Plugins
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Automatically install LSPs and related tools to stdpath for Neovim
      { 'williamboman/mason.nvim', config = true }, -- Must be loaded before dependants
      'williamboman/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',

      -- LSP progress is shown by noice (noice.lua).
    },
    config = function()
      -- Brief aside: **What is LSP?**
      --
      -- LSP is an initialism you've probably heard, but might not understand what it is.
      --
      -- LSP stands for Language Server Protocol. It's a protocol that helps editors
      -- and language tooling communicate in a standardized fashion.
      --
      -- In general, you have a "server" which is some tool built to understand a particular
      -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
      -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
      -- processes that communicate with some "client" - in this case, Neovim!
      --
      -- LSP provides Neovim with features like:
      --  - Go to definition
      --  - Find references
      --  - Autocompletion
      --  - Symbol Search
      --  - and more!
      --
      -- Thus, Language Servers are external tools that must be installed separately from
      -- Neovim. This is where `mason` and related plugins come into play.
      --
      -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
      -- and elegantly composed help section, `:help lsp-vs-treesitter`
      --  This function gets run when an LSP attaches to a particular buffer.
      --    That is to say, every time a new file is opened that is associated with
      --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      --    function will be executed to configure the current buffer
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          -- gd, gD, gr, gI and gy (definition/declaration/references/implementation/type) are
          -- global snacks.picker mappings in snacks.lua. These are LSP-only extras.
          map('<leader>D', function()
            Snacks.picker.lsp_type_definitions()
          end, 'Type [D]efinition')
          map('<leader>ds', function()
            Snacks.picker.lsp_symbols()
          end, '[D]ocument [S]ymbols')
          map('<leader>ws', function()
            Snacks.picker.lsp_workspace_symbols()
          end, '[W]orkspace [S]ymbols')

          -- Execute a code action, usually your cursor needs to be on top of an error
          -- or a suggestion from your LSP for this to activate.
          map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')

          -- Opens a popup that displays documentation about the word under your cursor
          --  See `:help K` for why this keymap.
          --  Neovim's own hover asks every attached server at once (in .vue files vtsls knows the
          --  TypeScript, vue_ls knows the HTML) and shows their answers together in one window,
          --  saying "No information available" only if none of them had anything.
          map('K', vim.lsp.buf.hover, 'Hover Documentation') -- border comes from 'winborder'

          -- Highlighting references of the word under the cursor is done by
          -- snacks.words (see snacks.lua), so there is no autocmd for it here.
          local client = vim.lsp.get_client_by_id(event.data.client_id)

          -- The following autocommand is used to enable inlay hints in your
          -- code, if the language server you are using supports them
          --
          -- This may be unwanted, since they displace some of your code
          if client and client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
            map('<leader>th', function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
            end, '[T]oggle Inlay [H]ints')
          end
        end,
      })

      -- LSP servers and clients are able to communicate to each other what features they support.
      --  By default, Neovim doesn't support everything that is in the LSP specification.
      --  When you add nvim-cmp, luasnip, etc. Neovim now has *more* capabilities.
      --  So, we create new capabilities with nvim cmp, and then broadcast that to the servers.
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = vim.tbl_deep_extend('force', capabilities, require('cmp_nvim_lsp').default_capabilities())

      -- Enable the following language servers
      --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
      --
      --  Add any additional override configuration in the following tables. Available keys are:
      --  - cmd (table): Override the default command used to start the server
      --  - filetypes (table): Override the default list of associated filetypes for the server
      --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
      --  - settings (table): Override the default settings passed when initializing the server.
      --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
      local servers = {
        -- clangd/gopls filetypes are the defaults minus names Neovim never assigns
        -- (they only produced "Unknown filetype" warnings in :checkhealth vim.lsp).
        clangd = {
          filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' }, -- dropped c.doxygen, cpp.doxygen
        },
        gopls = {
          filetypes = { 'go', 'gomod', 'gowork' }, -- dropped gotmpl
        },
        jedi_language_server = {},
        tailwindcss = {
          -- Web files only (its defaults also cover markdown, PHP, Elixir, Clojure, ... and it
          -- treats any .git folder as a project root, so it started in e.g. every README).
          filetypes = {
            'html',
            'css',
            'scss',
            'sass',
            'less',
            'javascript',
            'javascriptreact',
            'typescript',
            'typescriptreact',
            'vue',
            'svelte',
            'astro',
          },
        },
        -- cssls and tailwindcss both attach to .css files: cssls for plain CSS (properties,
        -- validation, formatting), tailwindcss for classes in @apply, theme values, etc.
        -- Teach cssls Tailwind's at-rules so it stops flagging @theme/@apply/@utility/...
        -- as "Unknown at rule" (other unknown at-rules, e.g. typos, are still reported).
        cssls = {
          on_init = function(client)
            -- The CSS server only loads custom data when told to (init_options.dataPaths is
            -- ignored by this server), so send it the Tailwind at-rules file once it's up.
            -- The list is wrapped once more because JSON-RPC spreads array params into
            -- arguments: the server's handler must receive the list itself.
            client:notify('css/customDataChanged', {
              { vim.uri.from_fname(vim.fn.stdpath 'config' .. '/data/tailwind.css-data.json') },
            })
          end,
        },
        rust_analyzer = {
          ['rust-analyzer'] = {
            checkOnSave = {
              command = 'clippy',
            },
            rustfmt = {
              overrideCommand = { 'leptosfmt', '--stdin', '--rustfmt' },
            },
            procMacro = {
              ignored = {
                leptos_macro = {
                  'component',
                  'server',
                },
              },
            },
          },
        },
        vtsls = {
          -- vtsls reads tsserver plugins from settings.vtsls.tsserver.globalPlugins
          -- (`init_options.plugins` is the ts_ls format and vtsls ignores it). Without this
          -- plugin vtsls can't answer anything in .vue files (hover, highlight, definitions...).
          settings = {
            vtsls = {
              tsserver = {
                globalPlugins = {
                  {
                    name = '@vue/typescript-plugin',
                    location = vim.fn.stdpath 'data' .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
                    languages = { 'vue' },
                    configNamespace = 'typescript',
                    enableForWorkspaceTypeScriptVersions = true,
                  },
                },
              },
            },
          },
          filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
        },
        vue_ls = {
          on_init = function(client)
            -- Symbols in .vue files (script and template) are renamed and referenced by vtsls,
            -- through the Vue TypeScript plugin; vue_ls answers those with "nothing to rename"
            -- and no references. That breaks inc-rename, which renames with the first
            -- rename-capable server (vue_ls attaches first) and gives up on its preview once
            -- vue_ls's empty references arrive. So leave rename and references to vtsls.
            -- vue_ls only loses renaming an HTML tag pair.
            client.server_capabilities.renameProvider = nil
            client.server_capabilities.referencesProvider = nil

            client.handlers['tsserver/request'] = function(_, result, context)
              local clients = vim.lsp.get_clients { bufnr = context.bufnr, name = 'vtsls' }
              if #clients == 0 then
                vim.notify('Could not found `vtsls` lsp client, vue_lsp would not work without it.', vim.log.levels.ERROR)
                return
              end
              local ts_client = clients[1]

              -- Neovim runs LuaJIT (Lua 5.1): `unpack` is a global, there is no `table.unpack`.
              local param = unpack(result)
              local id, command, payload = unpack(param)
              ts_client:exec_cmd({
                title = 'typescript.tsserverRequest:' .. command,
                command = 'typescript.tsserverRequest',
                arguments = {
                  command,
                  payload,
                },
              }, { bufnr = context.bufnr }, function(_, r)
                -- `r` is nil when tsserver returns nothing/an error; still answer so vue_ls isn't left waiting.
                local response_data = { { id, r and r.body } }
                ---@diagnostic disable-next-line: param-type-mismatch
                client:notify('tsserver/response', response_data)
              end)
            end
          end,
        },
        --
        lua_ls = {
          -- cmd = {...},
          -- filetypes = { ...},
          -- capabilities = {},
          settings = {
            Lua = {
              completion = {
                callSnippet = 'Replace',
              },
              -- You can toggle below to ignore Lua_LS's noisy `missing-fields` warnings
              diagnostics = { disable = { 'missing-fields' } },
              -- Neovim's runtime and plugin types come from lazydev (lazydev.lua), which
              -- adds only what a file actually requires; a fixed library here slows lua_ls.
              workspace = { checkThirdParty = false },
            },
          },
          capabilities = capabilities,
        },
      }

      -- Ensure the servers and tools above are installed
      --  To check the current status of installed tools and/or manually install
      --  other tools, you can run
      --    :Mason
      --
      --  You can press `g?` for help in this menu.
      require('mason').setup()

      -- You can add other tools here that you want Mason to install
      -- for you, so that they are available from within Neovim.
      local ensure_installed = vim.tbl_keys(servers or {})
      -- Non-LSP tools go only to mason-tool-installer (mason-lspconfig accepts server names only).
      --  tree-sitter-cli: nvim-treesitter (main branch) needs it to build parsers.
      --  markdownlint: used by nvim-lint (lint.lua).
      local tools = vim.list_extend(vim.deepcopy(ensure_installed), { 'tree-sitter-cli', 'markdownlint' })
      require('mason-tool-installer').setup { ensure_installed = tools }

      -- Register each server's config with the native vim.lsp.config API
      -- (Neovim 0.11+). mason-lspconfig v2 then calls vim.lsp.enable() for
      -- every installed server. Its old `handlers` option no longer exists.
      for server_name, server in pairs(servers) do
        server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})
        vim.lsp.config(server_name, server)
      end

      require('mason-lspconfig').setup {
        automatic_enable = true,
        ensure_installed = ensure_installed,
      }
    end,
  },
}
