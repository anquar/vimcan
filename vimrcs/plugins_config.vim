""""""""""""""""""""""""""""""
" => Vim-Plug
""""""""""""""""""""""""""""""
let s:vim_runtime = expand('<sfile>:p:h')."/.."
if empty(glob(s:vim_runtime . '/autoload/plug.vim'))
    silent execute '!curl -fLo '.s:vim_runtime.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin(s:vim_runtime . '/plugged')

" 搜索工具，并提供增强的结果列表
Plug 'mileszs/ack.vim', { 'as': 'ack.vim' }
" 缓冲区切换
Plug 'vim-scripts/bufexplorer.zip', { 'as': 'bufexplorer.vim' }
" Vim 的完整路径模糊文件、缓冲区、mru、标签等查找器
Plug 'ctrlpvim/ctrlp.vim', { 'as': 'ctrlp.vim' }
" 在 Vim 中无干扰地写作
Plug 'junegunn/goyo.vim', { 'as': 'goyo.vim' }
" 在编辑 Markdown、reStructuredText 或文本文件时模拟 iA Writer 环境
Plug 'amix/vim-zenroom2', { 'as': 'zenroom2.vim' }
" 状态栏插件
Plug 'itchyny/lightline.vim', { 'as': 'lightline.vim' }
" 文件浏览系统
Plug 'preservim/nerdtree', { 'as': 'nerdtree.vim' }
" 打开光标下的文件
Plug 'amix/open_file_under_cursor.vim', { 'as': 'open-file-under-cursor.vim' }
" 代码片段
Plug 'MarcWeber/vim-addon-mw-utils', { 'as': 'vim-addon-mw-utils.vim' }
Plug 'tomtom/tlib_vim', { 'as': 'tlib.vim' }
Plug 'garbas/vim-snipmate', { 'as': 'snipmate.vim' }
" 异步 Lint 工具
Plug 'dense-analysis/ale', { 'as': 'ale.vim' }
" 注释
Plug 'tpope/vim-commentary', { 'as': 'commentary.vim' }
" 扩大选择区域
Plug 'terryma/vim-expand-region', { 'as': 'expand-region.vim' }
" Git插件
Plug 'tpope/vim-fugitive', { 'as': 'fugitive.vim' }
" 左侧标志栏显示当前行的状态
Plug 'airblade/vim-gitgutter', { 'as': 'gitgutter.vim' }
" Git每一行的最近更新记录
Plug 'zivyangll/git-blame.vim', { 'as': 'git-blame.vim' }
" 文件浏览系统中的git状态插件
Plug 'Xuyuanp/nerdtree-git-plugin', { 'as': 'nerdtree-git.vim' }
" 文件浏览系统中的图标
Plug 'ryanoasis/vim-devicons', { 'as': 'nerdtree-devicons.vim' }
" 快速移动
Plug 'easymotion/vim-easymotion', { 'as': 'easymotion.vim' }
" 对象的选择和操作
Plug 'michaeljsmith/vim-indent-object', { 'as': 'indent-object.vim' }
" 多选
Plug 'mg979/vim-visual-multi', { 'as': 'visual-multi.vim' }
" 复制粘贴
Plug 'maxbrunsfeld/vim-yankstack', { 'as': 'yankstack.vim' }
" 分享代码
Plug 'mattn/vim-gist', { 'as': 'gist.vim' }
" 直观的显示缩进级别
Plug 'nathanaelkane/vim-indent-guides', { 'as': 'indent-guides.vim' }
" 编辑器配置
Plug 'editorconfig/editorconfig-vim', { 'as': 'editorconfig.vim' }
" 主题插件
Plug 'catppuccin/vim', { 'as': 'catppuccin.vim' }
" Markdown 支持
Plug 'godlygeek/tabular', { 'as': 'tabular.vim' }
Plug 'preservim/vim-markdown', { 'as': 'markdown.vim' }
" SystemVerilog 支持
Plug 'vhda/verilog_systemverilog.vim', { 'as': 'systemverilog.vim' }

call plug#end()


""""""""""""""""""""""""""""""
" => bufExplorer
""""""""""""""""""""""""""""""
let g:bufExplorerDefaultHelp=0
let g:bufExplorerShowRelativePath=1
let g:bufExplorerFindActive=1
let g:bufExplorerSortBy='name'
map <leader>o :BufExplorer<cr>


""""""""""""""""""""""""""""""
" => MRU
""""""""""""""""""""""""""""""
let MRU_Max_Entries = 400
map <leader>f :MRU<CR>


""""""""""""""""""""""""""""""
" => YankStack
""""""""""""""""""""""""""""""
let g:yankstack_yank_keys = ['y', 'd']

nmap <C-p> <Plug>yankstack_substitute_older_paste
nmap <C-n> <Plug>yankstack_substitute_newer_paste


""""""""""""""""""""""""""""""
" => CTRL-P
""""""""""""""""""""""""""""""
let g:ctrlp_working_path_mode = 0

" 快速查找并打开当前工作目录中的文件
let g:ctrlp_map = '<C-f>'
map <leader>j :CtrlP<cr>

" 快速查找并打开缓冲区
map <leader>b :CtrlPBuffer<cr>

let g:ctrlp_max_height = 20
let g:ctrlp_custom_ignore = 'node_modules\|^\.DS_Store\|^\.git\|^\.coffee'


""""""""""""""""""""""""""""""
" => ZenCoding
""""""""""""""""""""""""""""""
" 启用所有模式下的所有功能
let g:user_zen_mode='a'


""""""""""""""""""""""""""""""
" => snipMate (beside <TAB> support <CTRL-j>)
""""""""""""""""""""""""""""""
ino <C-j> <C-r>=snipMate#TriggerSnippet()<cr>
snor <C-j> <esc>i<right><C-r>=snipMate#TriggerSnippet()<cr>
let g:snipMate = { 'snippet_version' : 1 }


""""""""""""""""""""""""""""""
" => Vim grep
""""""""""""""""""""""""""""""
let Grep_Skip_Dirs = 'RCS CVS SCCS .svn generated'
set grepprg=/bin/grep\ -nH


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Nerd Tree
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:NERDTreeWinPos = "right"
let NERDTreeShowHidden=0
let NERDTreeIgnore = ['\.pyc$', '__pycache__']
let g:NERDTreeWinSize=35
map <leader>nn :NERDTreeToggle<cr>
map <leader>nb :NERDTreeFromBookmark<Space>
map <leader>nf :NERDTreeFind<cr>
let g:NERDTreeGitStatusUseNerdFonts = 1
let g:NERDTreeGitStatusShowIgnored = 1
let g:NERDTreeGitStatusShowClean = 1


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => surround
" 使用 gettext 注释字符串
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
vmap Si S(i_<esc>f)
au FileType mako vmap Si S"i${ _(<esc>2f"a) }<esc>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => lightline
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:lightline = {
      \ 'colorscheme': 'catppuccin_mocha',
      \ 'active': {
      \   'left': [ ['mode', 'paste'],
      \             ['fugitive', 'readonly', 'filename', 'modified'] ],
      \   'right': [ [ 'lineinfo' ], ['percent'] ]
      \ },
      \ 'component': {
      \   'readonly': '%{&filetype=="help"?"":&readonly?"🔒":""}',
      \   'modified': '%{&filetype=="help"?"":&modified?"+":&modifiable?"":"-"}',
      \   'fugitive': '%{exists("*FugitiveHead")?FugitiveHead():""}'
      \ },
      \ 'component_visible_condition': {
      \   'readonly': '(&filetype!="help"&& &readonly)',
      \   'modified': '(&filetype!="help"&&(&modified||!&modifiable))',
      \   'fugitive': '(exists("*FugitiveHead") && ""!=FugitiveHead())'
      \ },
      \ 'separator': { 'left': ' ', 'right': ' ' },
      \ 'subseparator': { 'left': ' ', 'right': ' ' }
      \ }

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Vimroom
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:goyo_width=100
let g:goyo_margin_top = 2
let g:goyo_margin_bottom = 2
nnoremap <silent> <leader>z :Goyo<cr>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Ale (语法检查器和 linter)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:ale_linters = {
\   'javascript': ['eslint'],
\   'python': ['flake8'],
\   'go': ['go', 'golint', 'errcheck']
\}

nmap <silent> <leader>a <Plug>(ale_next_wrap)

" 禁用突出显示
let g:ale_set_highlights = 0

" 仅在保存文件时运行 linting
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_enter = 0
let g:ale_virtualtext_cursor = 'disabled'


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Git gutter (Git diff)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:gitgutter_enabled=0
nnoremap <silent> <leader>d :GitGutterToggle<cr>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => EditorConfig (项目特定的 EditorConfig 规则)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:EditorConfig_exclude_patterns = ['fugitive://.*']


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Fugitive
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 将 Git 存储库行的链接复制到剪贴板
nnoremap <leader>v :.GBrowse!<CR>
xnoremap <leader>v :GBrowse!<CR>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Easymotion
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 禁用默认映射
let g:EasyMotion_do_mapping = 0
" 打开不区分大小写的特性
let g:EasyMotion_smartcase = 1
" " leader+s = [普通模式]设置easymotion用2个字符来搜索
" nmap <leader>s <Plug>(easymotion-overwin-f2)
" " leader+j = [普通，可视及操作符等待模式]快速向下移动
" nmap <leader>j <Plug>(easymotion-j)
" " leader+j = [普通，可视及操作符等待模式]快速向上移动
" nmap <leader>k <Plug>(easymotion-k)
" " leader+f = 查找字符
" map  <leader>f <Plug>(easymotion-bd-f)
" nmap <leader>f <Plug>(easymotion-overwin-f)
" " leader+w = 移动到单词
" map  <Leader>w <Plug>(easymotion-bd-w)
" nmap <Leader>w <Plug>(easymotion-overwin-w)