-- return {
--   'xeluxee/competitest.nvim',
--   dependencies = 'MunifTanjim/nui.nvim',
--   lazy = false,
--   config = function()
--     require('competitest').setup {
--       compile_command = {
--         cpp = { exec = 'g++', args = { '-std=c++23', '-Wall', '-O2', '$(FNAME)', '-o', '$(FNOEXT)' } },
--         c = { exec = 'gcc', args = { '-Wall', '-O2', '$(FNAME)', '-o', '$(FNOEXT)' } },
--         rust = { exec = 'rustc', args = { '$(FNAME)' } },
--       },
--       run_command = {
--         cpp = { exec = './$(FNOEXT)' },
--         c = { exec = './$(FNOEXT)' },
--         rust = { exec = './$(FNOEXT)' },
--       },
--       runner_ui = {
--         interface = 'popup',
--       },
--       testcases_use_single_file = false,
--       maximum_time = 5000,
--       output_compare_method = 'squish',
--     }
--   end,
-- }
-- 
return {
  'xeluxee/competitest.nvim',
  dependencies = 'MunifTanjim/nui.nvim',
  lazy = false,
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

