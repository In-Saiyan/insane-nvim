return {
  'CopilotC-Nvim/CopilotChat.nvim',
  lazy = false,
  keys = {
    { '<leader>ct', '<cmd>CopilotChatToggle<CR>', desc = 'Toggle Copilot Chat' },
  },
  dependencies = {
    { 'zbirenbaum/copilot.lua' },
    { 'nvim-lua/plenary.nvim' },
  },
  config = function()
    require('CopilotChat').setup {
      model = 'gpt-4o',
      window = {
        layout = 'vertical',
        width = 0.4,
      },
    }
  end,
}

