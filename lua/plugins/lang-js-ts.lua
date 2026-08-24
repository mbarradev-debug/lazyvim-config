-- JS/TS/React setup: LSP (vtsls), formatting (prettier via conform.nvim,
-- format-on-save is a LazyVim default), linting (eslint LSP diagnostics
-- + fix-on-save), Tailwind CSS LSP, and debugging (nvim-dap + dap-ui,
-- with Node/Chrome adapters wired up by the typescript extra).
return {
  { import = "lazyvim.plugins.extras.lang.typescript" },
  { import = "lazyvim.plugins.extras.lang.json" },
  { import = "lazyvim.plugins.extras.lang.tailwind" },
  { import = "lazyvim.plugins.extras.formatting.prettier" },
  { import = "lazyvim.plugins.extras.linting.eslint" },
  { import = "lazyvim.plugins.extras.dap.core" },
}
