" Highlight mise task scripts (run = '''…''' / """…""") as bash inside TOML
if expand('%:t') !~# '^\.\?mise\.' && expand('%:p') !~# '/mise/' | finish | endif
let b:is_bash = 1
unlet! b:current_syntax
syntax include @tomlBash syntax/sh.vim
let b:current_syntax = 'toml'
syntax region tomlBashScript matchgroup=tomlString start=/\v^\s*run\s*\=\s*'''/ end=/'''/ contains=@tomlBash keepend
syntax region tomlBashScript matchgroup=tomlString start=/\v^\s*run\s*\=\s*"""/ end=/"""/ contains=@tomlBash keepend
