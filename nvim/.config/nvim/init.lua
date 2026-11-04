-- KEYBINDINGS
vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.cmd('filetype indent on')
vim.opt.expandtab = true
vim.o.swapfile = false
vim.g.mapleader = " "
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.scrolloff = 8
vim.o.winborder = "rounded"
vim.o.termguicolors = true

vim.keymap.set('n', '<leader>pe', vim.cmd.Oil)
vim.keymap.set("n", "<C-j>", "<C-w><C-w>")
vim.keymap.set("n", "<C-k>", "<C-w><C-p>")
vim.keymap.set("n", "<C-c>", "<cmd>nohlsearch<CR>")
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("v", "<C-c>", "<Esc>")
vim.keymap.set("i", "<C-a>", "<C-o><S-a>")
vim.keymap.set("i", "<C-s>", "<C-o><S-i>")
vim.keymap.set("i", "<C-d>", "<C-o><S-s>")
vim.keymap.set("t", "<C-q>", "<C-\\><C-n>")
vim.keymap.set("n", "<leader>t", vim.cmd.tabnew)
vim.keymap.set("n", "<C-h>", vim.cmd.tabprev)
vim.keymap.set("n", "<C-l>", vim.cmd.tabnext)
vim.keymap.set("n", "<leader>g", vim.cmd.Neogit)
vim.keymap.set("n", "<leader>x", function()
  vim.cmd("split")
  vim.cmd("wincmd j")
  vim.cmd("set nonumber")
  vim.cmd("set norelativenumber")
  vim.cmd("resize 12")
  vim.cmd("terminal")
end)
vim.keymap.set("n", "<leader>z", function()
  vim.cmd("vsplit")
  vim.cmd("wincmd l")
  vim.cmd("set nonumber")
  vim.cmd("set norelativenumber")
  vim.cmd("terminal")
end)

vim.keymap.set("n", "<leader>y", "\"+y")
vim.keymap.set("v", "<leader>y", "\"+y")

-- Move lines
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")

-- Half page jumping in the middle
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Search terms in the middle
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- PACKAGES
vim.pack.add({
  { src = "https://github.com/vague-theme/vague.nvim" },
  { src = "https://github.com/nvim-mini/mini.pick" },
  { src = "https://github.com/nvim-mini/mini.icons" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
  { src = "https://github.com/L3MON4D3/LuaSnip" },
  { src = "https://github.com/rafamadriz/friendly-snippets" },
  { src = "https://github.com/cohama/lexima.vim" },
  { src = "https://github.com/saghen/blink.cmp",               version = "v1" },
  { src = "https://github.com/lambdalisue/vim-suda" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-flutter/flutter-tools.nvim" },
  { src = "https://github.com/stevearc/conform.nvim" },
  { src = "https://github.com/stevearc/oil.nvim" },
  { src = "https://github.com/ThePrimeagen/harpoon",           version = "harpoon2" },
  { src = "https://github.com/esmuellert/codediff.nvim" },
  { src = "https://github.com/NeogitOrg/neogit" },
})

-- MASON

require("mason").setup()

-- Icons
require('mini.icons').setup({
  -- style = 'ascii',
})

-- Pick

require('mini.pick').setup({
  -- mappings = {
  --     move_down = '<C-j>',
  --     move_up = '<C-k>',
  -- },
})

MiniPick.registry.files = function(local_opts, opts)
  local_opts = local_opts or {}

  local is_git = vim.fn.system('git rev-parse --is-inside-work-tree 2>/dev/null'):match('true')

  if is_git then
    local_opts.tool = 'git'
  else
    local_opts.tool = vim.fn.executable('rg') == 1 and 'rg' or nil
  end

  return MiniPick.builtin.files(local_opts, opts)
end

-- vim.keymap.set('n', '<leader>pf', function()
--     require('mini.pick').builtin.cli({
--         command = {
--             'rg',
--             '--files',
--             '--hidden',
--             '--glob', '!.git/',
--             '--glob', '!node_modules/',
--         },
--     })
-- end, { desc = 'Pick files with custom rg' })
vim.keymap.set('n', '<leader>pf', '<cmd>Pick files<CR>')
vim.keymap.set('n', '<leader>pp', '<cmd>Pick files tool="git"<CR>')
vim.keymap.set('n', '<leader>pg', '<cmd>Pick grep_live<CR>')

-- oil
require("oil").setup({
  columns = {
    "icon",
  },
  -- Buffer-local options to use for oil buffers
  buf_options = {
    buflisted = false,
    bufhidden = "hide",
  },
  view_options = {
    show_hidden = true,
  },
})

-- flutter tools
require("flutter-tools").setup {}

-- harpoon
local harpoon = require("harpoon")

harpoon:setup()

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)

vim.keymap.set("n", "<A-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

vim.keymap.set("n", "<A-1>", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<A-2>", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<A-3>", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<A-4>", function() harpoon:list():select(4) end)

vim.keymap.set("n", "<A-h>", function() harpoon:list():prev() end)
vim.keymap.set("n", "<A-l>", function() harpoon:list():next() end)

-- conform

local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    python = { "black" },
    json = { "jq" },
    -- javascript = { "biome" },
    -- javascriptreact = { "biome" },
    -- typescript = { "biome" },
    -- typescriptreact = { "biome" },
  },
  default_format_opts = {
    lsp_format = "fallback"
  }
})

vim.keymap.set("n", "<leader>ff", function() conform.format() end)
vim.keymap.set("v", "<leader>ff", function() conform.format() end)

-- LSP
require("mason-lspconfig").setup()

vim.lsp.config('qmlls', {
  cmd = { 'qmlls6' },
  root_markers = { '.git', '.qmllint.ini', 'qmldir', 'shell.qml' },
})
vim.lsp.enable('qmlls')

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      diagnostics = {
        globals = {
          'vim',
          'require'
        },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

vim.lsp.config('tailwindcss', {
})

vim.lsp.config('ts_ls', {
  root_dir = function(bufnr, on_dir)
    local root_markers = { 'package-lock.json', 'yarn.lock', 'pnpm-lock.yaml', 'bun.lockb', 'bun.lock' }
    root_markers = vim.fn.has('nvim-0.11.3') == 1 and { root_markers, { '.git' } }
        or vim.list_extend(root_markers, { '.git' })

    -- Only check for deno.json/deno.jsonc, ignore deno.lock
    local deno_root = vim.fs.root(bufnr, { 'deno.json', 'deno.jsonc' })
    local project_root = vim.fs.root(bufnr, root_markers)

    if deno_root and (not project_root or #deno_root >= #project_root) then
      return
    end

    on_dir(project_root or vim.fn.getcwd())
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function(args)
    local clients = vim.lsp.get_clients({ bufnr = args.buf })
    local formatters = conform.list_all_formatters()

    if #formatters > 0 then
      conform.format()
      return
    end

    if #clients > 0 then
      vim.lsp.buf.format({ bufnr = args.buf })
    end
  end,
}) -- An autocommand that formats on save

-- vim.keymap.set("n", "<leader>ff", vim.lsp.buf.format)
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, {})
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})

-- SNIPPETS

require("luasnip.loaders.from_vscode").lazy_load()


-- COMPLETIONS

require("blink.cmp").setup({
  enabled = function()
    return vim.bo.filetype ~= 'oil' and vim.bo.buftype ~= 'prompt'
  end,
  keymap = {
    preset = 'super-tab',
    ['<C-space>'] = { function(cmp) cmp.show({ providers = { 'snippets' } }) end },
    ['<CR>'] = { 'accept', 'fallback' },
  },
  signature = { enabled = true },
  completion = {
    ghost_text = { enabled = true },
    documentation = { auto_show = true },
    menu = {
      draw = {
        treesitter = { "lsp" }
      }
    },
  },
  fuzzy = { implementation = "lua" }
})

-- DIAGNOSTICS

vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  update_in_insert = true,
  underline = true,
  severity_sort = true,
})

vim.api.nvim_set_keymap('n', '<A-j>', '<cmd>lua vim.diagnostic.jump({count = 1})<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<A-k>', '<cmd>lua vim.diagnostic.jump({count = -1})<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>e', function()
  vim.diagnostic.open_float({ scope = 'line' })
end)

-- NEOGIT

local neogit = require("neogit")

neogit.setup {
  -- Disable the filewatcher to prevent constant status updates
  filewatcher = {
    interval = 1000,
    enabled = false, -- Set to false to stop monitoring .git/ directory
  },

  -- Disable auto-refresh to prevent automatic buffer updates
  auto_refresh = false, -- Manually refresh with your keybinding when needed

  -- Other relevant settings
  disable_insert_on_commit = false
}

-- COLORS
require("vague").setup({
  transparent = false,
  bold = true,
  italic = false,
  colors = {
    bg = "#141415",
    inactiveBg = "#1c1c24",
    fg = "#cdcdcd",
    floatBorder = "#878787",
    line = "#3e3e52",
    comment = "#606079",
    builtin = "#b4d4cf",
    func = "#c48282",
    string = "#e8b589",
    number = "#e0a363",
    property = "#c3c3d5",
    constant = "#aeaed1",
  },
})

vim.cmd("colorscheme vague")
