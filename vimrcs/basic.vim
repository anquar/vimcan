"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 配置:
"    -> 通用
"    -> VIM 用户界面
"    -> 颜色和字体
"    -> 文件，备份和撤销
"    -> 文本，制表符和缩进相关
"    -> 视觉模式相关
"    -> 移动，选项卡，窗口和缓冲区
"    -> 状态行
"    -> 编辑映射
"    -> 拼写检查
"    -> Misc
"    -> 帮助函数
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 通用
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 设置 VIM 必须记住多少行历史记录
set history=500

" 设置中文帮助信息
set helplang=cn

" 启用文件类型插件
filetype plugin on
filetype indent on

" 设置当文件从外部更改时自动读取
set autoread
au FocusGained,BufEnter * checktime

" 设置 leader 键
let mapleader = ","

" 快速保存
nmap <leader>w :w!<cr>

" :W sudo 保存文件
" (对于处理权限被拒绝的错误很有用)
command! W execute 'w !sudo tee % > /dev/null' <bar> edit!


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => VIM 用户界面
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 屏幕滚动时在光标上下方保留 n 行预览代码
set so=7

" 显示行号
set number
" 显示光标所在的当前行的行号，其他行都为相对于该行的相对行号
set relativenumber

" 避免中文 Windows 操作系统出现乱码
let $LANG='en'
set langmenu=en
source $VIMRUNTIME/delmenu.vim
source $VIMRUNTIME/menu.vim

" 打开 Wild 菜单
set wildmenu

" 忽略编译文件
set wildignore=*.o,*~,*.pyc
if has("win16") || has("win32")
    set wildignore+=.git\*,.hg\*,.svn\*
else
    set wildignore+=*/.git/*,*/.hg/*,*/.svn/*,*/.DS_Store
endif

" 始终显示当前位置
set ruler

" 命令栏的高度
set cmdheight=1

" 缓冲区在被放弃时会被隐藏
set hid

" 配置退格键，使其发挥应有的作用
set backspace=eol,start,indent
set whichwrap+=<,>,h,l

" 搜索时忽略大小写
set ignorecase

" 智能大小写搜索
set smartcase

" 突出显示搜索结果
set hlsearch

" 增量搜索
set incsearch

" 执行宏时不要重绘（良好的性能配置）
set lazyredraw

" 对于正则表达式，打开 magic
set magic

" 当文本指示器位于括号上方时显示匹配的括号
set showmatch

" 匹配括号时眨眼的十分之几秒
set mat=2

" 错误时没有烦人的声音
set noerrorbells
set novisualbell
set t_vb=
set tm=500

" 在 Mac Vim 上正确禁用错误时的声音
if has("gui_macvim")
    autocmd GUIEnter * set vb t_vb=
endif

" 向左侧添加一点额外的边距
set foldcolumn=1


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 颜色和字体
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 启用语法高亮
syntax enable

" 自动设置正则表达式引擎
set regexpengine=0

" 在 Gnome 终端中启用 256 色调色板
if $COLORTERM == 'gnome-terminal'
    set t_Co=256
endif

if exists('+termguicolors')
    set termguicolors
endif
try
    colorscheme catppuccin_mocha
catch
endtry

" 在 GUI 模式下运行时设置额外选项
if has("gui_running")
    set guioptions-=T
    set guioptions-=e
    set t_Co=256
    set guitablabel=%M\ %t
endif

" 设置 utf8 为标准编码，en_US 为标准语言
set encoding=utf8

" 使用 Unix 作为标准文件类型
set ffs=unix,dos,mac


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 文件，备份和撤销
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 关闭备份，因为大多数东西都在 SVN、git 等中...
set nobackup
set nowb
set noswapfile


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 文本，制表符和缩进相关
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 使用空格代替制表符
set expandtab

" 智能制表符
set smarttab

" 1 个制表符 == 4 空格
set shiftwidth=4
set tabstop=4

" 500 个字符换行
set lbr
set tw=500

set ai "Auto indent
set si "Smart indent
set wrap "Wrap lines


""""""""""""""""""""""""""""""
" => 视觉模式相关
""""""""""""""""""""""""""""""
" 视觉模式下按 * 或 # 搜索当前选择 超级有用！
vnoremap <silent> * :<C-u>call VisualSelection('', '')<CR>/<C-R>=@/<CR><CR>
vnoremap <silent> # :<C-u>call VisualSelection('', '')<CR>?<C-R>=@/<CR><CR>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 移动，选项卡，窗口和缓冲区
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 空格向上搜索，Ctrl+空格向下搜索
map <space> /
map <C-space> ?

" 按下 <leader>+Enter 时禁用突出显示
map <silent> <leader><cr> :noh<cr>

" 在窗口之间移动的智能方式
map <C-j> <C-W>j
map <C-k> <C-W>k
map <C-h> <C-W>h
map <C-l> <C-W>l

" 关闭当前缓冲区
map <leader>bd :Bclose<cr>:tabclose<cr>gT

" 关闭所有缓冲区
map <leader>ba :bufdo bd<cr>

map <leader>l :bnext<cr>
map <leader>h :bprevious<cr>

" 用于管理选项卡的有用映射
map <leader>tn :tabnew<cr>
map <leader>to :tabonly<cr>
map <leader>tc :tabclose<cr>
map <leader>tm :tabmove
map <leader>t<leader> :tabnext<cr>

" 让 'tl' 在此选项卡和上次访问的选项卡之间切换
let g:lasttab = 1
nmap <leader>tl :exe "tabn ".g:lasttab<CR>
au TabLeave * let g:lasttab = tabpagenr()

" 使用当前缓冲区的路径打开一个新选项卡在同一目录中编辑文件时非常有用
map <leader>te :tabedit <C-r>=escape(expand("%:p:h"), " ")<cr>/

" 将 CWD 切换到打开缓冲区的目录
map <leader>cd :cd %:p:h<cr>:pwd<cr>

" 指定在缓冲区之间切换时的行为
try
  set switchbuf=useopen,usetab,newtab
  set stal=2
catch
endtry

" 打开文件时返回上次编辑位置
au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif


""""""""""""""""""""""""""""""
" => 状态行
""""""""""""""""""""""""""""""
" 始终显示状态行
set laststatus=2

" 设置状态行格式
set statusline=\ %{HasPaste()}%F%m%r%h\ %w\ \ CWD:\ %r%{getcwd()}%h\ \ \ Line:\ %l\ \ Column:\ %c


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 编辑映射
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 将 0 重新映射到第一个非空白字符
map 0 ^

" 将 jk 映射为 ESC
inoremap jk <ESC>

" 使用 ALT+[jk] 或 (在 Mac 上使用) Command+[jk] 移动文本行
nmap <M-j> mz:m+<cr>`z
nmap <M-k> mz:m-2<cr>`z
vmap <M-j> :m'>+<cr>`<my`>mzgv`yo`z
vmap <M-k> :m'<-2<cr>`>my`<mzgv`yo`z

if has("mac") || has("macunix")
  nmap <D-j> <M-j>
  nmap <D-k> <M-k>
  vmap <D-j> <M-j>
  vmap <D-k> <M-k>
endif

" 保存时删除尾随空白，对于某些文件类型很有用
fun! CleanExtraSpaces()
    let save_cursor = getpos(".")
    let old_query = getreg('/')
    silent! %s/\s\+$//e
    call setpos('.', save_cursor)
    call setreg('/', old_query)
endfun

if has("autocmd")
    autocmd BufWritePre *.txt,*.js,*.py,*.wiki,*.sh,*.coffee :call CleanExtraSpaces()
endif


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 拼写检查
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 按 <leader>ss 将切换和取消切换拼写检查
map <leader>ss :setlocal spell!<cr>

" 快捷键
map <leader>sn ]s
map <leader>sp [s
map <leader>sa zg
map <leader>s? z=


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Misc
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 删除 Windows ^M - 当编码混乱时
noremap <Leader>m mmHmt:%s/<C-V><cr>//ge<cr>'tzt'm

" 快速打开缓冲区进行涂鸦
map <leader>q :e ~/buffer<cr>

" 快速打开 Markdown 缓冲区进行涂鸦
map <leader>x :e ~/buffer.md<cr>

" 打开和关闭粘贴模式
map <leader>pp :setlocal paste!<cr>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 帮助函数
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 如果启用粘贴模式则返回 true
function! HasPaste()
    if &paste
        return 'PASTE MODE  '
    endif
    return ''
endfunction

" 删除缓冲区时不要关闭窗口
command! Bclose call <SID>BufcloseCloseIt()
function! <SID>BufcloseCloseIt()
    let l:currentBufNum = bufnr("%")
    let l:alternateBufNum = bufnr("#")

    if buflisted(l:alternateBufNum)
        buffer #
    else
        bnext
    endif

    if bufnr("%") == l:currentBufNum
        new
    endif

    if buflisted(l:currentBufNum)
        execute("bdelete! ".l:currentBufNum)
    endif
endfunction

function! CmdLine(str)
    call feedkeys(":" . a:str)
endfunction

function! VisualSelection(direction, extra_filter) range
    let l:saved_reg = @"
    execute "normal! vgvy"

    let l:pattern = escape(@", "\\/.*'$^~[]")
    let l:pattern = substitute(l:pattern, "\n$", "", "")

    if a:direction == 'gv'
        call CmdLine("Ack '" . l:pattern . "' " )
    elseif a:direction == 'replace'
        call CmdLine("%s" . '/'. l:pattern . '/')
    endif

    let @/ = l:pattern
    let @" = l:saved_reg
endfunction
