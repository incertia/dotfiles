require('fzf-lua').setup({
  'fzf-native',
  files = {
    no_ignore = true,
    follow = true,
    hidden = true,
    rg_opts = [[--color=never --hidden --files -g "!.git" -g "!.cache" -g "!target" -g "!.venv" -g "!.uv-cache" -g "!__pycache__" -g "!node_modules"]],
  },
  grep = {
    no_ignore = true,
    follow = true,
    hidden = true,
    rg_opts = [[--line-number --column --color=never --hidden -g "!.git" -g "!.cache" -g "!target" -g "!.venv" -g "!.uv-cache" -g "!__pycache__" -g "!node_modules"]],
  },
  keymap = {
    fzf = {
      ["ctrl-q"] = "select-all+accept"
    },
  },
})
