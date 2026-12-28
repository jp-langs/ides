" jpcl/Vim/syntax/jpcl.vim
if exists('b:current_syntax')
  finish
endif

syntax sync fromstart
syntax case ignore
syntax match jpclNumber /\v[+-]?(0x\x+|0o[0-7]+|0b[01]+|\d[0-9_]*(\.\d*)?(e[+-]?\d+)?|inf(inity)?|nan)>/
syntax match jpclLiteral /\<\%(true\|false\|null\|none\|nil\)\>/
syntax case match
syntax match jpclKey /[[:alnum:]_.-]\+?\?\ze\s*:/
syntax match jpclDirective /^\s*\zs\~schema\ze\s*:/
syntax match jpclSection /^\s*\zs\[[^]]\+\]/
syntax region jpclString start=/"/ skip=/\\\\\|\\"/ end=/"/ oneline
syntax region jpclString start=/'/ skip=/\\\\\|\\'/ end=/'/ oneline
syntax match jpclComment /\~\~.*/
syntax region jpclComment start=/\~\*/ end=/\*\~/

highlight default link jpclKey Identifier
highlight default link jpclDirective PreProc
highlight default link jpclSection Title
highlight default link jpclString String
highlight default link jpclNumber Number
highlight default link jpclLiteral Constant
highlight default link jpclComment Comment
let b:current_syntax = 'jpcl'
