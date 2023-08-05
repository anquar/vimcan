set nocompatible          " 不与 Vi 兼容

"""""""""""""""
" 基本配置
"""""""""""""""
filetype indent on        " 开启文件类型检查,并载入与该类型对应的缩进规则
syntax on                 " 打开语法高亮,自动识别代码,使用多种颜色显示
set t_Co=256              " 启用256色
set encoding=utf-8        " 编码
set noshowmode            " 在底部不显示当前模式，由 lightline 插件显示
set showcmd               " 命令模式下,在底部显示当前键入的指令
set mouse=a               " 支持使用鼠标
set expandtab             " 自动将 Tab 转为空格
set tabstop=4             " 按下 Tab 键时显示的空格数
set shiftwidth=4          " 在文本上按下>>（增加一级缩进）、<<（取消一级缩进）或者==（取消全部缩进）时，每一级的字符数
set softtabstop=4         " Tab 转为多少个空格
set backspace=2           " 回退多少个空格
set history=1000          " 历史记录条数
set autoread              " 当文件被改动时自动载入
set nobackup              " 从不备份
set noswapfile            " 禁止生成临时文件
set incsearch             " 增量搜索
set ignorecase            " 搜索忽略大小写
set smartindent           " 为 C 程序提供自动缩进

""""""""""""""
" 外观配置
""""""""""""""
set number                " 显示行号
set relativenumber        " 显示光标所在的当前行的行号，其他行都为相对于该行的相对行号
set cursorline            " 光标所在的当前行高亮
set textwidth=80          " 设置行宽，即一行显示多少个字符
set wrapmargin=2          " 指定折行处与编辑窗口的右边缘之间空出的字符数
set scrolloff=5           " 垂直滚动时，光标距离顶部/底部的位置（单位：行）
set sidescrolloff=15      " 水平滚动时，光标距离行首或行尾的位置（单位：字符）。该配置在不折行时比较有用
set laststatus=2          " 是否显示状态栏。0 表示不显示，1 表示只在多窗口时显示，2 表示显示
set cmdheight=2           " 命令行高度
set ruler                 " 在状态栏显示光标的当前位置（位于哪一行哪一列）
set hlsearch              " 搜索高亮
set langmenu=zh_CN.UTF-8  " 设置中文菜单语言
set helplang=cn           " 设置中文帮助信息
set showmatch             " 高亮显示匹配的括号

""""""""""""""
" 插件
""""""""""""""
" 自动安装插件管理工具
let data_dir = '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
    silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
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
" 文件浏览系统中的git状态插件
Plug 'Xuyuanp/nerdtree-git-plugin', { 'as': 'nerdtree-git.vim' }
" 文件浏览系统中的图标
Plug 'ryanoasis/vim-devicons', { 'as': 'nerdtree-devicons.vim' }
" 快捷注释
Plug 'preservim/nerdcommenter', { 'as': 'nerdcommenter.vim' }
" 快速移动
Plug 'easymotion/vim-easymotion', { 'as': 'easymotion.vim' }

call plug#end()

""""""""""""""
" 插件配置
""""""""""""""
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

""""""""""""""
" 主题配置
""""""""""""""
if exists('+termguicolors')
    let &t_8f="<Esc>[38;2;%lu;%lu;%lum"
    let &t_8b="<Esc>[48;2;%lu;%lu;%lum"
    set termguicolors
endif
colorscheme catppuccin_mocha
let g:lightline = {'colorscheme': 'catppuccin_mocha'}

""""""""""""""
" 快捷键配置
""""""""""""""
" 将空格作为前缀键
let mapleader=" "
" jk = [插入模式]ESC
inoremap jk <ESC>
" leader+g = [普通模式]显示当前行的git责任
nnoremap <leader>g :<C-u>call gitblame#echo()<CR>
nnoremap <leader>n :NERDTreeFocus<CR>
nnoremap <C-n> :NERDTree<CR>
nnoremap <leader>e :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>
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
" Ctrl+j = [插入模式]在当前行的位置快速插入下一行
inoremap <C-j> <C-o>o
" Ctrl+k = [插入模式]在当前行的位置快速插入上一行
inoremap <C-k> <C-o>O
" Ctrl+l = [插入模式]快速跳转到当前行的末尾
inoremap <C-l> <C-o>A
" Ctrl+h = [插入模式]快速跳转到当前行的开头
inoremap <C-h> <C-o>I

