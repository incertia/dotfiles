-- add any custom grammars here
vim.api.nvim_create_autocmd('User', { pattern = 'TSUpdate',
  callback = function()
    require('nvim-treesitter.parsers').lean = {
      install_info = {
        url = 'https://github.com/Julian/tree-sitter-lean',
        -- optional entries:
        --branch = 'develop', -- only needed if different from default branch
        --location = 'parser', -- only needed if the parser is in subdirectory of a "monorepo"
        --generate = true, -- only needed if repo does not contain pre-generated `src/parser.c`
        --generate_from_json = false, -- only needed if repo does not contain `src/grammar.json` either
        --queries = 'queries/neovim', -- also install queries from given directory
      },
    }
  end
})

ensure_installed = {
  "c",
  "cpp",
  "lua",
  "go",
  "haskell",
  "idris",
  "markdown",
  "markdown_inline",
  "python",
  "rust",
  "toml",
  "vim",
  "yaml",
  "zig",
}

if vim.fn.executable('tree-sitter') ~= 1 then
  local buf = vim.api.nvim_create_buf(false, true) -- not listed, scratch
  vim.api.nvim_set_option_value('buftype', 'nofile', { buf = buf })
  vim.api.nvim_set_option_value('bufhidden', 'wipe', { buf = buf })

  vim.api.nvim_buf_set_text(buf, 0, 0, 0, 0, {
    '',
    '     tree-sitter command not found',
    '     Perhaps you want to install tree-sitter-cli',
    '',
  })

  local gwidth = vim.api.nvim_list_uis()[1].width
  local gheight = vim.api.nvim_list_uis()[1].height
  local width = 60
  local height = 4
  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    row = (gheight - height) * 0.5 - 15,
    col = (gwidth - width) * 0.5,
    border = 'double',
    focusable = true,
  })

  vim.api.nvim_set_option_value('number', false, { win = win })
  vim.api.nvim_set_option_value('relativenumber', false, { win = win })
end

local ts = require('nvim-treesitter')
ts.install(ensure_installed)

vim.api.nvim_create_autocmd('FileType', {
  pattern = ts.get_installed('parsers'),
  callback = function()
    vim.treesitter.start()
    vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  end,
})

-- local context = require('treesitter-context')
-- context.setup({
--   multiline_threshold=8,
--   trim_scope = 'inner',
-- })
