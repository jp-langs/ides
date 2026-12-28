" tests/editor.vim
set runtimepath^=jpcl/Vim
filetype plugin on
syntax enable
edit examples/servers.jp
call assert_equal('jpcl', &filetype)
call assert_equal('~~ %s', &commentstring)
call setline(1, ['~schema: "./rules.jp"', '[string]', 'settings?: {', 'port: 3032', '~~ note', 'flag: true', '~* block', 'end *~'])
function! CheckGroup(line, column, expected)
  let actual = synIDattr(synID(a:line, a:column, 1), 'name')
  call assert_equal(a:expected, actual)
endfunction
call CheckGroup(1, 1, 'jpclDirective')
call CheckGroup(1, 10, 'jpclString')
call CheckGroup(2, 3, 'jpclSection')
call CheckGroup(3, 9, 'jpclKey')
call CheckGroup(4, 7, 'jpclNumber')
call CheckGroup(5, 4, 'jpclComment')
call CheckGroup(6, 8, 'jpclLiteral')
call CheckGroup(8, 1, 'jpclComment')
if has('nvim-0.11')
  call assert_equal('jpcl-lsp', luaeval('vim.lsp.config.jpcl.cmd[1]'))
endif
if !empty(v:errors)
  for message in v:errors
    echomsg message
  endfor
  cquit
endif
qa!
