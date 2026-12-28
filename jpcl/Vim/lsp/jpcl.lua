-- jpcl/Vim/lsp/jpcl.lua
return {
  cmd = { 'jpcl-lsp', '--stdio' },
  filetypes = { 'jpcl' },
  root_markers = { '.git', 'schema.jp' },
}
