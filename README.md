# vimcan

#### 介绍

最基本vim配置


#### 安装

ssh方式：

```bash
git clone git@gitee.com:wuaq/vimcan.git ~/.vim
```
or https方式：

```bash
git clone https://gitee.com/wuaq/vimcan.git ~/.vim
```

then

安装：

```bash
sh ~/.vim/install.sh
```

#### 快捷键

> `<leader>` 默认是 `空格`

- 光标跳转窗口快捷键
  - `Ctrl + j` = 光标移动到下方窗口
  - `Ctrl + k` = 光标移动到上方窗口
  - `Ctrl + h` = 光标移动到左边窗口
  - `Ctrl + l` = 光标移动到右边窗口
- 行编辑快捷键
  - `Alt + j` = 将当前行移动到下一行
  - `Alt + k` = 将当前行移动上两行
- 缓冲区快捷键
  - `<leader> + bc` = 关闭当前缓冲区
  - `<leader> + ba` = 关闭所有缓冲区
  - `<leader> + bn` = 快速打开一个新的缓冲区
  - `<leader> + l` = 切换到下一个缓冲区
  - `<leader> + h` = 切换到上一个缓冲区
  - `<leader> + x` = 快速打开markdown缓冲区
- 选项卡快捷键
  - `<leader> + tn` = 创建新的选项卡
  - `<leader> + to` = 仅保留当前选项卡
  - `<leader> + tc` = 关闭当前选项卡
  - `<leader> + tm` = 移动当前选项卡
  - `<leader> + tt` = 切换到下一个选项卡
  - `<leader> + tl` = 切换到上一次访问的选项卡
  - `<leader> + te` = 使用当前缓冲区的路径打开一个新选项卡
  - `<leader> + n` = 在NerdTree中打开当前编辑文件
  - `<leader> + e` = NerdTree开关
- 移动快捷键
  - `<leader> + j` = 快速向下移动
  - `<leader> + k` = 快速向上移动
  - `<leader> + f` = 查找单个字符
  - `<leader> + s` = 查找两个字符
  - `<leader> + w` = 移动到单词
- 其他快捷键
  - `jk` = ESC
  - `<leader> + enter` = 禁用突出显示
  - `<leader> + cd` = 将CWD切换到打开缓冲区的目录
  - `<leader> + m` = 删除 Windows ^M - 当编码混乱时
  - `<leader> + q` = 退出vim并忽略所有未保存的修改
  - `<leader> + p` = 打开和关闭粘贴模式
  - `<leader> + g` = 显示当前行的git责任
  - `<leader> + i` = 设置行号和相对行号
  - `<leader> + o` = 取消行号和相对行号


#### 增强技能
- 在命令模式下`:W`可以使用sudo方式保存文件
- 在视觉模式下可以使用`*`或`#`键搜索选中内容

