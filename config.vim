"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 配置:
"    -> 通用
"    -> VIM 用户界面
"    -> 颜色和字体
"    -> 插件
"    -> 文件，备份和撤销
"    -> 文本，制表符和缩进相关
"    -> 视觉模式相关
"    -> 移动，选项卡，窗口和缓冲区
"    -> 编辑映射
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

" 启用鼠标
set mouse=a

" 启用文件类型插件
filetype plugin on
filetype indent on

" 设置当文件从外部更改时自动读取
set autoread
au FocusGained,BufEnter * checktime

" 设置 leader 键
let mapleader = ' '

" :W sudo 保存文件
" (对于处理权限被拒绝的错误很有用)
command! W execute 'w !sudo tee % > /dev/null' <bar> edit!


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => VIM 用户界面
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 屏幕滚动时在光标上下方保留 n 行预览代码
set so=3

" 显示行号
set number
" 显示光标所在的当前行的行号，其他行都为相对于该行的相对行号
set relativenumber

" 避免中文 Windows 操作系统出现乱码
" let $LANG='en'
" set langmenu=en
" source $VIMRUNTIME/delmenu.vim
" source $VIMRUNTIME/menu.vim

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
" set foldcolumn=1
set foldcolumn=0


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 颜色和字体
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 启用语法高亮
syntax enable

" 自动设置正则表达式引擎
set regexpengine=0

" 在终端中启用 256 色调色板
if exists('+termguicolors')
    set t_Co=256
    set termguicolors
endif

" 在 GUI 模式下运行时设置额外选项
if has("gui_running")
    set guioptions-=T
    set guioptions-=e
    set t_Co=256
    set guitablabel=%M\ %t
endif

" 设置 utf-8 为标准编码
set termencoding=utf-8
set encoding=utf-8
set fileencodings=utf-8,ucs-bom,gbk,cp936,gb2312,gb18030

" 使用 Unix 作为标准文件类型
set ffs=unix,dos,mac


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 插件
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 自动安装插件管理工具
let data_dir = '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
    silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin(data_dir . '/plugged')
" 主题插件
Plug 'catppuccin/vim', { 'as': 'catppuccin.vim' }
" 状态栏插件
Plug 'itchyny/lightline.vim', { 'as': 'lightline.vim' }
" 左侧标志栏显示当前行的状态
Plug 'airblade/vim-gitgutter', { 'as': 'gitgutter.vim' }
" Git每一行的最近更新记录
Plug 'zivyangll/git-blame.vim'
" 文件浏览系统
Plug 'preservim/nerdtree', { 'as': 'nerdtree.vim' }
" 懒搜索
Plug 'junegunn/fzf', { 'as': 'fzf.vim' }
" 文件浏览系统中的git状态插件
Plug 'Xuyuanp/nerdtree-git-plugin', { 'as': 'nerdtree-git.vim' }
" 文件浏览系统中的图标
Plug 'ryanoasis/vim-devicons', { 'as': 'nerdtree-devicons.vim' }
" 快捷注释
Plug 'preservim/nerdcommenter', { 'as': 'nerdcommenter.vim' }
" 快速移动
Plug 'easymotion/vim-easymotion', { 'as': 'easymotion.vim' }
call plug#end()

" NerdTree git插件的配置
let g:NERDTreeGitStatusUseNerdFonts = 1
let g:NERDTreeGitStatusShowIgnored = 1
let g:NERDTreeGitStatusShowClean = 1

" NerdCommenter的配置
let g:NERDCreateDefaultMappings = 1
let g:NERDSpaceDelims = 1
let g:NERDCompactSexyComs = 1
let g:NERDCommentEmptyLines = 1
let g:NERDTrimTrailingWhitespace = 1

" Easymotion的配置
let g:EasyMotion_do_mapping = 0 " 禁用默认映射
let g:EasyMotion_smartcase = 1 " 打开不区分大小写的特性

" 主题配置
colorscheme catppuccin_mocha
" 始终显示状态行
set laststatus=2

" 状态栏设置
let g:lightline = {
      \ 'colorscheme': 'catppuccin_mocha',
      \ 'active': {
      \   'left': [ [ 'mode', 'paste' ],
      \             [ 'readonly', 'filename', 'modified' ] ],
      \   'right': [ [ 'lineinfo' ],
      \              [ 'percent' ],
      \              [ 'searchcount', 'fileformat', 'fileencoding', 'filetype' ] ]
      \ },
      \ 'component_function': {
      \   'searchcount': 'LightlineSearchCount'
      \ },
      \ }

" 搜索计数函数
function! LightlineSearchCount() abort
  if !v:hlsearch
    return ''
  endif
  try
    let result = searchcount(#{recompute: 1, maxcount: -1})
    if empty(result) || result.total ==# 0
      return ''
    endif
    if result.incomplete ==# 1
      return printf(' [?/?]')
    elseif result.incomplete ==# 2
      if result.total > result.maxcount && result.current > result.maxcount
        return printf(' [>%d/>%d]', result.current, result.total)
      elseif result.total > result.maxcount
        return printf(' [%d/>%d]', result.current, result.total)
      endif
    endif
    return printf(' [%d/%d]', result.current, result.total)
  catch
    return ''
  endtry
endfunction

" 搜索后自动更新状态栏
augroup searchcount_statusline
  autocmd!
  autocmd CursorMoved * call lightline#update()
augroup END

" leader+g = [普通模式]显示当前行的git责任
nnoremap <leader>g :<C-u>call gitblame#echo()<CR>
nnoremap <leader>n :NERDTreeFind<CR>
nnoremap <leader>e :NERDTreeToggle<CR>
" leader+s = [普通模式]设置easymotion用2个字符来搜索
nmap <leader>s <Plug>(easymotion-overwin-f2)
" leader+j = [普通，可视及操作符等待模式]快速向下移动
nmap <leader>j <Plug>(easymotion-j)
" leader+j = [普通，可视及操作符等待模式]快速向上移动
nmap <leader>k <Plug>(easymotion-k)
" leader+f = 查找字符
map  <leader>f <Plug>(easymotion-bd-f)
nmap <leader>f <Plug>(easymotion-overwin-f)
" leader+w = 移动到单词
map  <Leader>w <Plug>(easymotion-bd-w)
nmap <Leader>w <Plug>(easymotion-overwin-w)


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

" 1000 个字符换行
set lbr
set tw=1000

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
" 按下 <leader>+Enter 时禁用突出显示
map <silent> <leader><cr> :noh<cr>

" 在窗口之间移动的智能方式
map <C-j> <C-W>j
map <C-k> <C-W>k
map <C-h> <C-W>h
map <C-l> <C-W>l

" 关闭当前缓冲区
map <leader>bc :Bclose<cr>:tabclose<cr>gT

" 关闭所有缓冲区
map <leader>ba :bufdo bd<cr>

" 快速打开缓冲区进行涂鸦
map <leader>bn :e ~/buffer<cr>

map <leader>l :bnext<cr>
map <leader>h :bprevious<cr>

" 用于管理选项卡的有用映射
map <leader>tn :tabnew<cr>
map <leader>to :tabonly<cr>
map <leader>tc :tabclose<cr>
map <leader>tm :tabmove
map <leader>tt :tabnext<cr>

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


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => 编辑映射
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 将 0 重新映射到第一个非空白字符
map 0 ^

" 将 jk 映射为 ESC
inoremap jk <ESC>

" 使用 Shift+[jk] 移动文本行
nmap <S-j> mz:m+<cr>`z
nmap <S-k> mz:m-2<cr>`z
vmap <S-j> :m'>+<cr>`<my`>mzgv`yo`z
vmap <S-k> :m'<-2<cr>`>my`<mzgv`yo`z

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
" => Misc
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 删除 Windows ^M - 当编码混乱时
noremap <Leader>m mmHmt:%s/<C-V><cr>//ge<cr>'tzt'm

" 快速关闭所有内容，忽略修改，并退出
map <leader>q :qa!<cr>

" 快速打开 Markdown 缓冲区进行涂鸦
map <leader>x :e ~/buffer.md<cr>

" 打开和关闭粘贴模式
map <leader>p :setlocal paste!<cr>

" 设置显示行号和相对行号
map <leader>i :set nu relativenumber<cr>

" 取消显示行号和相对行号
map <leader>o :set nonu norelativenumber<cr>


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
