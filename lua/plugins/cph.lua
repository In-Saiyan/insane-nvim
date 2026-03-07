-- Helper function to process the LeetCode payload
local function handle_leetcode_problem(task)
  local cwd = vim.fn.getcwd()
  local problem_name = task.name or "unknown"
  local url = task.url or ""
  local parsed_code = task.parsedCode or ""
  local tests = task.tests or {}

  local dir = cwd .. "/LeetCode"
  vim.fn.mkdir(dir, "p")
  local filepath = dir .. "/" .. problem_name .. ".cpp"
  local content = "// URL: " .. url .. "\n" .. parsed_code

  local f = io.open(filepath, "w")
  if not f then
    vim.notify("Failed to create file: " .. filepath, vim.log.levels.ERROR)
    return
  end
  f:write(content)
  f:close()

  -- Save test cases in competitest format inside your preferred .tests dir
  local tc_dir = dir .. "/.tests"
  vim.fn.mkdir(tc_dir, "p")
  for i, test in ipairs(tests) do
    local input_path = tc_dir .. "/" .. problem_name .. "_input" .. (i - 1) .. ".txt"
    local output_path = tc_dir .. "/" .. problem_name .. "_output" .. (i - 1) .. ".txt"
    local inf = io.open(input_path, "w")
    if inf then inf:write(test.input or ""); inf:close() end
    local outf = io.open(output_path, "w")
    if outf then outf:write(test.output or ""); outf:close() end
  end

  vim.cmd("edit " .. vim.fn.fnameescape(filepath))
  vim.notify("LeetCode: " .. problem_name .. " received! (" .. #tests .. " test cases)", vim.log.levels.INFO)
end

-- Function to start the LeetCode listener
local function listen_leetcode()
  local uv = vim.uv or vim.loop
  local server = uv.new_tcp()

  local ok = pcall(function() server:bind("127.0.0.1", 27121) end)
  if not ok then
    vim.notify("Port 27121 busy — stop CompetiTest listen first", vim.log.levels.ERROR)
    return
  end

  server:listen(1, function(listen_err)
    if listen_err then
      vim.schedule(function()
        vim.notify("LeetCode listen error: " .. tostring(listen_err), vim.log.levels.ERROR)
      end)
      return
    end

    local client = uv.new_tcp()
    server:accept(client)

    local raw = ""
    client:read_start(function(_, chunk)
      if chunk then
        raw = raw .. chunk
        local header_end = raw:find("\r\n\r\n")
        if header_end then
          local headers = raw:sub(1, header_end - 1)
          local body = raw:sub(header_end + 4)
          local content_length = tonumber(headers:match("[Cc]ontent%-[Ll]ength:%s*(%d+)"))

          if content_length and #body >= content_length then
            client:read_stop()
            local resp = "HTTP/1.1 200 OK\r\nContent-Length: 0\r\nConnection: close\r\n\r\n"
            client:write(resp, function()
              if not client:is_closing() then client:close() end
            end)
            if not server:is_closing() then server:close() end

            local json_str = body:sub(1, content_length)
            vim.schedule(function()
              local decode_ok, task = pcall(vim.fn.json_decode, json_str)
              if decode_ok and task then
                handle_leetcode_problem(task)
              else
                vim.notify("Failed to parse LeetCode payload", vim.log.levels.ERROR)
              end
            end)
          end
        end
      else
        if not client:is_closing() then client:close() end
        if not server:is_closing() then server:close() end
      end
    end)
  end)

  vim.notify("Listening for LeetCode problem on port 27121...", vim.log.levels.INFO)
end

-- Function to submit via cph-submit
local function submit_codeforces()
  vim.cmd("w")
  local lines = vim.api.nvim_buf_get_lines(0, 0, 5, false)
  local url = nil
  for _, line in ipairs(lines) do
    local match = line:match("^// URL: (https?://[%S]+)")
    if match then
      url = match
      break
    end
  end
  if not url then
    vim.notify("No URL found! Expected '// URL: ...' in first 5 lines.", vim.log.levels.ERROR)
    return
  end

  if url:match("leetcode%.com") then
    vim.notify("LeetCode submit is not supported yet", vim.log.levels.WARN)
    return
  end

  local problem_name = vim.fn.expand("%:t:r")
  local all_lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local source_code = table.concat(all_lines, "\n")
  local language_id = 91 -- GNU G++23 14.2 (64 bit, msys2) on Codeforces

  local payload = vim.fn.json_encode({
    empty = false,
    url = url,
    problemName = problem_name,
    sourceCode = source_code,
    languageId = language_id,
  })

  local tmpfile = os.tmpname()
  local f = io.open(tmpfile, "w")
  if not f then
    vim.notify("Failed to create temp file", vim.log.levels.ERROR)
    return
  end
  f:write(payload)
  f:close()

  local script_file = os.tmpname() .. ".py"
  local sf = io.open(script_file, "w")
  sf:write([[
import http.server, json, sys, os, threading

payload_file = sys.argv[1]
script_file = sys.argv[2]
with open(payload_file, "r") as f:
    payload = f.read()
os.unlink(payload_file)
os.unlink(script_file)

empty = json.dumps({"empty": True})
served = False

class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        global served
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Headers", "cph-submit")
        self.end_headers()
        if not served and self.path == "/getSubmit":
            self.wfile.write(payload.encode())
            served = True
            threading.Timer(6, lambda: server.shutdown()).start()
        else:
            self.wfile.write(empty.encode())
    def do_OPTIONS(self):
        self.send_response(200)
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Headers", "cph-submit")
        self.send_header("Access-Control-Allow-Methods", "GET, OPTIONS")
        self.end_headers()
    def log_message(self, format, *args):
        pass

try:
    server = http.server.HTTPServer(("127.0.0.1", 27121), Handler)
    server.serve_forever()
except OSError:
    sys.exit(1)
]])
  sf:close()

  os.execute(string.format("nohup python3 '%s' '%s' '%s' >/dev/null 2>&1 &", script_file, tmpfile, script_file))
  vim.notify("Submitting... cph-submit will pick it up in ~3s", vim.log.levels.INFO)
end

-----------------------------------------------------------------------------
-- PLUGIN SPECIFICATION
-----------------------------------------------------------------------------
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
    -- Added the custom listeners directly to the keys table
    { '<leader>ll', listen_leetcode, desc = 'LeetCode: Listen for Problem' },
    { '<leader>cs', submit_codeforces, desc = 'CTest: Submit via cph-submit' },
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
      -- Still kept as false so the manual LeetCode files are read properly
      testcases_use_single_file = false,
      maximum_time = 5000,
      output_compare_method = 'squish',
    }

    -- Cursor placement inside while loop for newly created C++ templates
    vim.api.nvim_create_autocmd("BufReadPost", {
      pattern = "*.cpp",
      callback = function()
        if not vim.bo.modified then
          local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
          for i, line in ipairs(lines) do
            if line:match("while%(_%-%-%){") then
              vim.api.nvim_win_set_cursor(0, { i + 1, 8 })
              vim.cmd("startinsert")
              return
            end
          end
        end
      end,
      once = true,
    })
  end,
}
