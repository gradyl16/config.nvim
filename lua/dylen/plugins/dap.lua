-- dap.lua
--
-- Configure interactive debugging capabilities

return {
  'mfussenegger/nvim-dap',
  dependencies = {
    'rcarriga/nvim-dap-ui', -- Creates a beautiful debugger UI
    'nvim-neotest/nvim-nio', -- Required dependency for nvim-dap-ui
    'williamboman/mason.nvim', -- Installs the debug adapters for you
    'jay-babu/mason-nvim-dap.nvim',
  },
  -- Loaded on the first debug key (or when another plugin, e.g. nvim-java, requires it).
  keys = {
    {
      '<F5>',
      function()
        require('dap').continue()
      end,
      desc = 'Debug: Start/Continue',
    },
    {
      '<F1>',
      function()
        require('dap').step_into()
      end,
      desc = 'Debug: Step Into',
    },
    {
      '<F2>',
      function()
        require('dap').step_over()
      end,
      desc = 'Debug: Step Over',
    },
    {
      '<F3>',
      function()
        require('dap').step_out()
      end,
      desc = 'Debug: Step Out',
    },
    {
      '<F4>',
      function()
        require('dap').terminate()
      end,
      desc = 'Debug: Terminate',
    },
    -- F9 (not <leader>b, which waited on <leader>bd = delete buffer)
    {
      '<F9>',
      function()
        require('dap').toggle_breakpoint()
      end,
      desc = 'Debug: Toggle Breakpoint',
    },
    {
      '<leader>B',
      function()
        require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ')
      end,
      desc = 'Debug: Set Breakpoint',
    },
    -- See the last session's result (e.g. output after an unhandled exception).
    {
      '<F7>',
      function()
        require('dapui').toggle()
      end,
      desc = 'Debug: See last session result.',
    },
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    -- The UI must be set up before dapui.open()/toggle() can work.
    dapui.setup()

    -- Installs adapters and, via the default handler ({} = use it for every
    -- installed adapter), registers mason-nvim-dap's adapter + launch configs:
    --   python   -> debugpy (uses $VIRTUAL_ENV, so venv-selector's choice applies)
    --   codelldb -> C, C++, Rust
    --   delve    -> Go (mason builds it with `go`, so only when Go is installed)
    --   bash     -> bash-debug-adapter
    --   js       -> js-debug-adapter (install only; configured by hand below,
    --               since mason-nvim-dap ships no pwa-node configs)
    -- Java is left to nvim-java, which sets up java-debug-adapter itself.
    local adapters = { 'python', 'codelldb', 'bash', 'js' }
    if vim.fn.executable 'go' == 1 then
      table.insert(adapters, 'delve')
    end
    require('mason-nvim-dap').setup {
      ensure_installed = adapters,
      handlers = {},
    }

    -- JavaScript / TypeScript (Node) via vscode-js-debug
    dap.adapters['pwa-node'] = {
      type = 'server',
      host = 'localhost',
      port = '${port}',
      executable = {
        command = vim.fn.stdpath 'data' .. '/mason/bin/js-debug-adapter',
        args = { '${port}' },
      },
    }
    local attach = {
      type = 'pwa-node',
      request = 'attach',
      name = 'Node: Attach to process',
      processId = require('dap.utils').pick_process,
      cwd = '${workspaceFolder}',
    }
    dap.configurations.javascript = {
      {
        type = 'pwa-node',
        request = 'launch',
        name = 'Node: Launch file',
        program = '${file}',
        cwd = '${workspaceFolder}',
      },
      attach,
    }
    dap.configurations.typescript = {
      {
        type = 'pwa-node',
        request = 'launch',
        name = 'Node: Launch file',
        program = '${file}',
        cwd = '${workspaceFolder}',
        -- Node 22.17 needs this flag to run .ts directly (on by default from 22.18).
        runtimeArgs = { '--experimental-strip-types' },
      },
      attach,
    }

    -- Open the UI when a session starts, close it when it ends (nvim-dap-ui README).
    dap.listeners.before.attach.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.launch.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated.dapui_config = function()
      dapui.close()
    end
    dap.listeners.before.event_exited.dapui_config = function()
      dapui.close()
    end
  end,
}
