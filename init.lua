vim.o.compatible=false

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
{
  "johmsalas/text-case.nvim",
  dependencies = { "nvim-telescope/telescope.nvim" },
  config = function()
    require("textcase").setup({})
    require("telescope").load_extension("textcase")
  end,
  keys = {
    "ga", -- Default invocation prefix
    { "ga.", "<cmd>TextCaseOpenTelescope<CR>", mode = { "n", "x" }, desc = "Telescope" },
  },
  cmd = {
    -- NOTE: The Subs command name can be customized via the option "substitude_command_name"
    "Subs",
    "TextCaseOpenTelescope",
    "TextCaseOpenTelescopeQuickChange",
    "TextCaseOpenTelescopeLSPChange",
    "TextCaseStartReplacingCommand",
  },
  -- If you want to use the interactive feature of the `Subs` command right away, text-case.nvim
  -- has to be loaded on startup. Otherwise, the interactive feature of the `Subs` will only be
  -- available after the first executing of it or after a keymap of text-case.nvim has been used.
  lazy = false,
},
  { 'echasnovski/mini.nvim', version = false },
  { "NeogitOrg/neogit",
     dependencies = { "nvim-lua/plenary.nvim" },
  },
})
require('mini.ai').setup({
  custom_textobjects = {
    t = false,
    e = function()
      local from = { line = 1, col = 1 }
      local to = {
        line = vim.fn.line('$'),
        col = math.max(vim.fn.getline('$'):len(), 1)
      }
      return { from = from, to = to, vis_mode = 'V' }
    end
  }
})
require('mini.align').setup({
  mappings = {
    start = '',
    start_with_preview = '<leader>t',
  }
})
require('mini.trailspace').setup()
function requireNeogit()
  vim.keymap.set('n', 'q', vim.cmd.quit, { noremap = true, silent = true })
  local neogit = require('neogit')
  neogit.setup {
    kind = "replace",
    log_view = {
      kind = "replace"
    },
    reflog_view = {
      kind = "replace",
    },
    popup = {
      kind = "vsplit"
    },
    mappings = {
      status = {
        ["o"] = "GoToFile",
        ["q"] = false,
        ["I"] = false,
        ["x"] = false,
        ["s"] = false,
        ["S"] = false,
        ["<c-s>"] = false,
        ["u"] = false,
        ["K"] = false,
        ["U"] = false,
      }
    },
  }
  local git = require("neogit.lib.git")
  function f(offset)
    return git.log.list( { 'HEAD', ("--skip=%s"):format(offset) }, nil, nil, false, nil )
  end
  local commits = git.log.list( {'HEAD'}, nil, nil, false, nil )
  local LogViewBuffer = require("neogit.buffers.log_view")
  LogViewBuffer.new( commits, {}, {}, f, "Commits in " .. git.branch.current()):open()
end

-- Most important
-- Annoying sounds stop

vim.o.visualbell = true
vim.o.directory  = vim.fn.stdpath('data') .. "/vim_tmp"
vim.o.scrolloff  = 3
vim.o.history    = 50

vim.o.wildignorecase = true
vim.o.infercase      = true
vim.o.ignorecase     = true
vim.o.smartcase      = true

vim.o.number = true
vim.o.wrap   = false

vim.o.hlsearch  = true
vim.o.showmatch = false

vim.o.shiftwidth  = 2
vim.o.tabstop     = 2
vim.o.softtabstop = 2
vim.o.expandtab   = true
vim.o.linebreak   = true
vim.o.autoread    = false
vim.o.foldlevel   = 9999

-- FROM sensible.vim
vim.o.encoding   = 'utf-8'
vim.o.autoindent = true
vim.o.backspace  = 'indent,eol,start'
vim.o.incsearch  = true
vim.o.laststatus = 2
vim.o.ruler      = true
vim.o.showcmd    = true
vim.o.wildmenu   = true
vim.o.display    = 'lastline'
vim.o.listchars  = [[tab:>\ ,trail:-,extends:>,precedes:<,nbsp:+]]
vim.o.hidden     = true

-- set colors
vim.o.termguicolors=false
vim.cmd.syntax('on')
vim.cmd.filetype('plugin indent on')
vim.cmd.colorscheme('desert')
vim.cmd.highlight('LineNr guibg=NONE')
-- Some syntax plugins light to highlight {} or () forever
-- I want to see them as normal text
-- normal_parens can also be manually called later with a nnoremap
function normal_parens()
  vim.cmd([[
    syntax match _parens /[(){}]/
    hi _parens ctermfg=NONE ctermbg=NONE
  ]])
end
-- vim.api.nvim_create_autocmd('Syntax', {pattern="*", callback = normal_parens})

-- Plugin options
vim.g.scratch_persistence_file = vim.fn.stdpath('data') .. '/.scratch'
vim.g.scratch_no_mappings      = 1
vim.g.gitgutter_diff_base      = 'HEAD'
vim.g.gitgutter_diff_args      = '-w'
vim.g.gitgutter_map_keys       = 0
vim.g.gitgutter_enabled        = 0
vim.g.airline_powerline_fonts  = 1
vim.g.airline_theme            = 'base16_tomorrow'

-- <<Pressing shift is hard>> bindings
vim.keymap.set({'n', 'v'}, ';', ':',   { noremap = true })
vim.keymap.set({'n', 'v'}, ',', ';',   { noremap = true })
vim.keymap.set('n',        '@;', '@:', { noremap = true })
vim.keymap.set('n',        'Y',  'y$', { noremap = true })
vim.keymap.set('v',        'Y',  '$y', { noremap = true })

-- Native copy bindings
vim.keymap.set({'n', 'v'}, '<leader>y', '"+y', { noremap = true })
vim.keymap.set({'n', 'v'}, '<leader>p', '"+p', { noremap = true })
vim.keymap.set({'n', 'v'}, '<leader>P', '"+P', { noremap = true })

vim.keymap.set('v', '<Tab>',   '>gv', { noremap = true })
vim.keymap.set('v', '<S-Tab>', '<gv', { noremap = true })

vim.keymap.set('n', 'Q', 'qq',              { noremap = true })
vim.keymap.set('v', 'Q', ':normal <Right>', { noremap = true })
vim.keymap.set('v', 'q', ':normal <Right>', { noremap = true })
vim.keymap.set('v', '@', ':normal @q<CR>',  { noremap = true, silent = true })

vim.keymap.set('n', 'zK', 'zkzx', { noremap = true })
vim.keymap.set('n', 'zJ', 'zjzx', { noremap = true })

-- Settings bindings
vim.keymap.set('n', '<leader>w', function() vim.o.wrap=true           end, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>W', function() vim.o.wrap=false          end, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>v', function() vim.o.virtualedit='all'   end, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>V', function() vim.o.virtualedit='block' end, { noremap = true, silent = true })
vim.keymap.set('n', '<leader>b', normal_parens,                            { noremap = true, silent = true })

-- Cleanup bindings
vim.keymap.set('n', '<leader>st', MiniTrailspace.trim,             { noremap = true, silent = true })
vim.keymap.set('n', '<leader>sT', MiniTrailspace.trim_last_lines,  { noremap = true, silent = true })
-- No longer necessary, see :help Ctrl-L
-- vim.keymap.set('n', '<C-L>',      function() vim.o.hlsearch=false     end, { noremap = true, silent = true })

-- Folding
vim.keymap.set('n', '<leader>fmi', function() vim.o.foldmethod='indent' end,  { noremap = true, silent = true })
vim.keymap.set('n', '<leader>f0',  function() vim.o.foldlevel=0 end,          { noremap = true, silent = true })

-- Bash comfort bindings
vim.keymap.set('n', '<leader>b', [=[:s/^\(\s*\)export\s\+\(\w\+\)=\(.*\)$/\1[[ -z "${\2:-}" ]] \&\& export \2=\3/<CR>]=], { noremap = true})

function bash_cmd(opts)
  local currshell = 'bash'
  local buf = vim.api.nvim_get_current_buf()
  local lines = vim.api.nvim_buf_get_lines(buf, opts.line1 - 1, opts.line2, false)
  local prefix = lines[1]:match('^%s*') .. '# > '
  local flags = '-ueo'
  if #lines > 1 then flags = '-ueo' end
  table.insert(lines, 1, 'exec 2>&1; set ' .. flags .. ' pipefail;')
  -- prepare to drop previous stale output
  local start_opt, last_opt = opts.line2, opts.line2
  local total = vim.api.nvim_buf_line_count(buf)
  while last_opt < total and vim.api.nvim_buf_get_lines(buf, last_opt, last_opt + 1, false)[1]:sub(1, #prefix) == prefix do
    last_opt = last_opt + 1
  end
  local ns = vim.api.nvim_create_namespace('bash_livestream')
  local start_id = vim.api.nvim_buf_set_extmark(buf, ns, start_opt, 0, {})
  local last_id = vim.api.nvim_buf_set_extmark(buf, ns, last_opt, 0, {})
  -- run
  local tmp = vim.fn.tempname() .. '.sh'
  vim.fn.writefile(lines, tmp)
  local res = vim.system({ currshell, tmp }, { text = true }):wait()
  vim.fn.delete(tmp)
  -- print
  local out = {}
  local text = (res.stdout or '') .. (res.stderr or '')
  for _, l in ipairs(vim.split(text, '\n', { trimempty = true })) do
    out[#out + 1] = prefix .. l
  end
  if res.code ~= 0 then out[#out + 1] = prefix .. '[exit ' .. res.code .. ']' end
    vim.api.nvim_buf_set_lines(buf, vim.api.nvim_buf_get_extmark_by_id(buf, ns, start_id, {})[1], vim.api.nvim_buf_get_extmark_by_id(buf, ns, last_id, {})[1], false, out)
end

function bash_cmd_async(opts)
  -- buf data
  local buf = vim.api.nvim_get_current_buf()
  local lines = vim.api.nvim_buf_get_lines(buf, opts.line1 - 1, opts.line2, false)
  local prefix_base = lines[1]:match('^%s*')
  local prefix = prefix_base .. '# > '
  local ns = vim.api.nvim_create_namespace('')
  -- prepare notif
  local frames = { '⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏' }
  local frame_idx = 1
  local notif_row = opts.line1 - 1
  local notif_id = vim.api.nvim_buf_set_extmark(buf, ns, notif_row, 0, {
    virt_lines = { { { prefix_base .. '# ' .. frames[frame_idx] .. ' running...', 'Comment' } } },
  })
  local timer = vim.uv.new_timer()
  local function render_notif()
    vim.api.nvim_buf_set_extmark(buf, ns, notif_row, 0, {
      id = notif_id,
    virt_lines = { { { prefix_base .. '# ' .. frames[frame_idx] .. ' running...', 'Comment' } } },
    })
  end
  timer:start(80, 80, vim.schedule_wrap(function()
    if not vim.api.nvim_buf_is_valid(buf)
        or #vim.api.nvim_buf_get_extmark_by_id(buf, ns, notif_id, {}) == 0 then
      if not timer:is_closing() then
        timer:stop()
        timer:close()
      end
      return
    end
    frame_idx = (frame_idx % #frames) + 1
    render_notif()
  end))
  -- prepare tmp script
  local currshell = 'bash'
  local flags = '-ueo'
  if #lines > 1 then flags = '-uexo' end
  table.insert(lines, 1, 'exec 2>&1; set ' .. flags .. ' pipefail;')
  -- prepare to drop previous stale output
  local start_opt, last_opt = opts.line2, opts.line2
  local total = vim.api.nvim_buf_line_count(buf)
  while last_opt < total and vim.api.nvim_buf_get_lines(buf, last_opt, last_opt + 1, false)[1]:sub(1, #prefix) == prefix do
    last_opt = last_opt + 1
  end
  local start_id = vim.api.nvim_buf_set_extmark(buf, ns, start_opt, 0, { })
  local last_id = vim.api.nvim_buf_set_extmark(buf, ns, last_opt, 0, { })

  -- prepare to stream
  --local function to_buf
  local pending = false
  local pending_col = 0
  local function on_stdout(err, data)
    assert(not err, err)
    vim.schedule(function()
      if not data then return end
      if not vim.api.nvim_buf_is_valid(buf) then return end
      -- idex
      local last = vim.api.nvim_buf_get_extmark_by_id(buf, ns, last_id, {})
      if #last == 0 then return end
      last = last[1]
      local start = vim.api.nvim_buf_get_extmark_by_id(buf, ns, start_id, {})
      if #start == 0 then return end
      start = start[1]
      -- chunks
      local chunks = vim.split(data:gsub('\r?\n$', ''), '\n', { plain = true })
      local out = {}
      for _, l in ipairs(chunks) do
        if pending then
          vim.api.nvim_buf_set_text(buf, start -1, pending_col, last-1, pending_col, {l})
          pending = false
          pending_col = pending_col + #l
        else
          out[#out + 1] = prefix .. l
          pending_col = #out[#out]
        end
      end
      vim.api.nvim_buf_set_lines(buf, start, last, false, out)
      -- notif
      local last = vim.api.nvim_buf_get_extmark_by_id(buf, ns, last_id, {})
      if #last > 0 and last[1] > 0 then
        notif_row = last[1] - 1
        render_notif()
      end
      start_id = last_id
      pending = not (data:sub(-1) == '\n')
    end)
  end
  -- run
  local tmp = vim.fn.tempname() .. '.sh'
  vim.fn.writefile(lines, tmp)
  local res = vim.system({ currshell, tmp }, { stdout = on_stdout, text = true }, function()
    vim.schedule(function()
      vim.fn.delete(tmp)
      vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
    end)
  end)
end

vim.api.nvim_create_user_command('Bash', bash_cmd_async, { range = true, desc = 'Run lines as a temp bash script, insert output below' })

