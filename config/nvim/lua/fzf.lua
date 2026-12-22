local ignore = {
  -- version control
  ".git", ".jj", ".hg", ".svn",

  -- generic build directories and vendored dependencies
  "build", "dist", "out",
  "vendor", "third_party", "third-party",
  ".cache", ".direnv", ".ccache",

  -- lean
  ".lake", ".elan", "lake-packages", "lean_packages",
  "*.olean*", "*.ilean",

  -- python
  ".venv", "venv", "__pypackages__", "__pycache__",
  ".uv-cache", ".pytest_cache", ".mypy_cache", ".ruff_cache",
  ".hypothesis", ".tox", ".nox", ".eggs",
  "*.egg-info", "*.dist-info", "*.py[cod]",

  -- zig
  ".zig-cache", "zig-cache", "zig-out", "zig-pkg",

  -- rust
  "target", ".rustup",
  "**/.cargo/registry", "**/.cargo/git",

  -- node
  "node_modules", ".npm", ".pnpm-store",
  "**/.yarn/cache", "**/.yarn/unplugged", "**/.yarn/sdks",
  ".next", ".nuxt", ".svelte-kit", ".astro",
  ".turbo", ".vite", ".parcel-cache",
  "*.min.js", "*.min.css", "*.js.map", "*.css.map",

  -- c / c++ / cmake / meson
  "CMakeFiles", "CMakeCache.txt", "cmake-build-*",
  "meson-logs", "meson-private", "meson-info",

  -- jvm / gradle
  ".gradle", "*.class",

  -- compiled binaries and objects
  "*.o", "*.obj", "*.a", "*.lib",
  "*.so", "*.so.*", "*.dylib", "*.dll", "*.exe",
  "*.pdb", "*.dSYM",

  -- coverage and profiling
  "coverage", "htmlcov", ".coverage", ".coverage.*",
  "*.profraw", "*.profdata", "*.gcda", "*.gcno",

  -- editor and filesystem artifacts
  ".DS_Store", "Thumbs.db", "*.swp", "*.swo",
}

local rg_ignore = table.concat(vim.tbl_map(function(pattern)
  return "-g " .. vim.fn.shellescape("!" .. pattern)
end, ignore), " ")

local fd_ignore = table.concat(vim.tbl_map(function(pattern)
  return "-E " .. vim.fn.shellescape(pattern)
end, ignore), " ")

require("fzf-lua").setup({
  "fzf-native",
  files = {
    no_ignore = true,
    follow = true,
    hidden = true,
    rg_opts = "--color=never --files " .. rg_ignore,
    fd_opts = "--color=never --type f --type l " .. fd_ignore,
  },
  grep = {
    no_ignore = true,
    follow = true,
    hidden = true,
    rg_opts = "--line-number --column --no-heading --color=never "
      .. rg_ignore .. " -e",
  },
  keymap = {
    fzf = {
      ["ctrl-q"] = "select-all+accept",
    },
  },
})
