"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => GUI 相关
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 根据系统设置字体
if has("mac") || has("macunix")
    set gfn=IBM\ Plex\ Mono:h14,Hack:h14,Source\ Code\ Pro:h15,Menlo:h15
elseif has("win16") || has("win32")
    set gfn=IBM\ Plex\ Mono:h14,Source\ Code\ Pro:h12,Bitstream\ Vera\ Sans\ Mono:h11
elseif has("gui_gtk2")
    set gfn=IBM\ Plex\ Mono\ 14,:Hack\ 14,Source\ Code\ Pro\ 12,Bitstream\ Vera\ Sans\ Mono\ 11
elseif has("linux")
    set gfn=IBM\ Plex\ Mono\ 14,:Hack\ 14,Source\ Code\ Pro\ 12,Bitstream\ Vera\ Sans\ Mono\ 11
elseif has("unix")
    set gfn=Monospace\ 11
endif

" 禁用滚动条（真正的黑客不会使用滚动条进行导航！）
set guioptions-=r
set guioptions-=R
set guioptions-=l
set guioptions-=L

" 配色方案
colorscheme catppuccin_mocha


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 快速编辑和重新加载 vimrc 配置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
map <leader>e :e! ~/.vim_runtime/extra_configs.vim<cr>
autocmd! bufwritepost ~/.vim_runtime/extra_configs.vim source ~/.vim_runtime/extra_configs.vim


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 打开持久撤消
"    意味着即使关闭缓冲区/VIM 也可以撤消
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
try
    set undodir=~/.vim_runtime/temp_dirs/undodir
    set undofile
catch
endtry


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 命令模式相关
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 命令行上的智能映射
cno $h e ~/
cno $d e ~/Desktop/
cno $j e ./
cno $c e <C-\>eCurrentFileDir("e")<cr>

" 在命令行上浏览时 $q 非常有用
" 它会删除直到最后一个斜杠的所有内容
cno $q <C-\>eDeleteTillSlash()<cr>

" 类似 Bash 的命令行键
cnoremap <C-A> <Home>
cnoremap <C-E> <End>
cnoremap <C-K> <C-U>

cnoremap <C-P> <Up>
cnoremap <C-N> <Down>

" Map ½ to something useful
map ½ $
cmap ½ $
imap ½ $


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 圆括号/方括号
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
vnoremap $1 <esc>`>a)<esc>`<i(<esc>
vnoremap $2 <esc>`>a]<esc>`<i[<esc>
vnoremap $3 <esc>`>a}<esc>`<i{<esc>
vnoremap $$ <esc>`>a"<esc>`<i"<esc>
vnoremap $q <esc>`>a'<esc>`<i'<esc>
vnoremap $e <esc>`>a`<esc>`<i`<esc>

" Map auto complete of (, ", ', [
inoremap $1 ()<esc>i
inoremap $2 []<esc>i
inoremap $3 {}<esc>i
inoremap $4 {<esc>o}<esc>O
inoremap $q ''<esc>i
inoremap $e ""<esc>i


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 一般缩写
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
iab xdate <C-r>=strftime("%d/%m/%y %H:%M:%S")<cr>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Omni complete functions
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
autocmd FileType css set omnifunc=csscomplete#CompleteCSS


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Ack 搜索并处理显示
"    需要 ack.vim - 它比 vimgrep/grep 好得多
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 如果可能的话使用 the_silver_searcher （比 Ack 快得多）
if executable('ag')
  let g:ackprg = 'ag --vimgrep --smart-case'
endif

" 当您在所选文本后按 gv 时
vnoremap <silent> gv :call VisualSelection('gv', '')<CR>

" 打开 Ack 并将光标置于正确位置
map <leader>g :Ack

" 当您按 <leader>r 时，您可以搜索并替换所选文本
vnoremap <silent> <leader>r :call VisualSelection('replace', '')<CR>

" 快速修复窗口，非常有用
"
" 当使用 Ack 搜索时，通过执行以下操作来显示您的结果：
"   <leader>cc
"
" 要转到下一个搜索结果，请执行以下操作：
"   <leader>n
"
" 要转到上一个搜索结果，请执行以下操作：
"   <leader>p
"
map <leader>cc :botright cope<cr>
map <leader>co ggVGy:tabnew<cr>:set syntax=qf<cr>pgg
map <leader>n :cn<cr>
map <leader>p :cp<cr>

" 确保在快速修复窗口中输入永远不会被覆盖
autocmd BufReadPost quickfix nnoremap <buffer> <CR> <CR>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 帮助函数
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
func! DeleteTillSlash()
    let g:cmd = getcmdline()

    if has("win16") || has("win32")
        let g:cmd_edited = substitute(g:cmd, "\\(.*\[\\\\]\\).*", "\\1", "")
    else
        let g:cmd_edited = substitute(g:cmd, "\\(.*\[/\]\\).*", "\\1", "")
    endif

    if g:cmd == g:cmd_edited
        if has("win16") || has("win32")
            let g:cmd_edited = substitute(g:cmd, "\\(.*\[\\\\\]\\).*\[\\\\\]", "\\1", "")
        else
            let g:cmd_edited = substitute(g:cmd, "\\(.*\[/\]\\).*/", "\\1", "")
        endif
    endif

    return g:cmd_edited
endfunc

func! CurrentFileDir(cmd)
    return a:cmd . " " . escape(expand("%:p:h"), " ") . "/"
endfunc

"=================================================================================
"
"   以下文件包含有关如何运行当前打开的代码的命令。
"   与大多数代码编辑器一样，默认映射设置为 F5。
"   根据您的需要进行更改，请记住它不会与任何其他键盘映射发生冲突。
"
"   注意：不同系统的编译器可能有所不同。 例如，对于C和C++，我们假设它分别是gcc和g++，但它可能不一样。
"        建议在运行代码之前先检查编译器是否安装，或者甚至切换到不同的编译器。
"
"   注意：添加对更多编程语言的支持
"
"   只需在 endif 语句之前添加另一个 elseif 块，方法与每种情况下的操作相同。
"   请注意在每个 elseif 块后面添加制表符空格（类似于 python）。 例如：
"
"   elseif &filetype == '<your_file_extension>'
"       exec '!<your_compiler> %'
"
"   注意：% 符号表示当前打开的文件的名称及其扩展名。 time 命令显示执行所花费的时间。
"        如果您不想让系统显示时间，请删除 time 命令
"
"=================================================================================

map <F5> :call CompileRun()<CR>
imap <F5> <Esc>:call CompileRun()<CR>
vmap <F5> <Esc>:call CompileRun()<CR>

func! CompileRun()
exec "w"
if &filetype == 'c'
    exec "!gcc % -o %<"
    exec "!time ./%<"
elseif &filetype == 'cpp'
    exec "!g++ % -o %<"
    exec "!time ./%<"
elseif &filetype == 'java'
    exec "!javac %"
    exec "!time java %"
elseif &filetype == 'sh'
    exec "!time bash %"
elseif &filetype == 'python'
    exec "!time python3 %"
elseif &filetype == 'html'
    exec "!google-chrome % &"
elseif &filetype == 'go'
    exec "!go build %<"
    exec "!time go run %"
elseif &filetype == 'matlab'
    exec "!time octave %"
endif
endfunc
