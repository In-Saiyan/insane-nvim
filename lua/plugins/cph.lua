return {
  'xeluxee/competitest.nvim',
  dependencies = 'MunifTanjim/nui.nvim',
  lazy = false,
  keys = {
    { '<F5>', '<cmd>CompetiTest run<CR>', desc = 'Run testcases' },
    { '<leader>cpr', '<cmd>CompetiTest run<CR>', desc = 'Run' },
    { '<leader>cpt', '<cmd>CompetiTest run_no_compile<CR>', desc = 'Run no compile' },
    { '<leader>cpu', '<cmd>CompetiTest show_ui<CR>', desc = 'Show UI' },
    { '<leader>cpa', '<cmd>CompetiTest add_testcase<CR>', desc = 'Add testcase' },
    { '<leader>cpe', '<cmd>CompetiTest edit_testcase<CR>', desc = 'Edit testcase' },
    { '<leader>cpd', '<cmd>CompetiTest delete_testcase<CR>', desc = 'Delete testcase' },
    { '<leader>cpp', '<cmd>CompetiTest receive problem<CR>', desc = 'Receive problem' },
    { '<leader>cpc', '<cmd>CompetiTest receive contest<CR>', desc = 'Receive contest' },
  },
  config = function()
    require('competitest').setup {
      compile_command = {
        cpp = { exec = 'g++', args = { '-std=c++23', '-Wall', '-O2', '$(FNAME)', '-o', '$(FNOEXT)' } },
        c = { exec = 'gcc', args = { '-Wall', '-O2', '$(FNAME)', '-o', '$(FNOEXT)' } },
        rust = { exec = 'rustc', args = { '$(FNAME)' } },
      },
      run_command = {
        cpp = { exec = './$(FNOEXT)' },
        c = { exec = './$(FNOEXT)' },
        rust = { exec = './$(FNOEXT)' },
      },
      runner_ui = {
        interface = 'popup',
      },
      testcases_directory = '.tests',
      testcases_use_single_file = true,
      maximum_time = 5000,
      output_compare_method = 'squish',
    }
  end,
}
