# vimcan

#### 介绍

最基本vim配置


#### 安装

```bash
git clone -b basic git@gitee.com:wuaq/vimcan.git ~/.vim_runtime
```
or
```bash
git clone -b basic https://gitee.com/wuaq/vimcan.git ~/.vim_runtime
```
then

安装：
```bash
sh ~/.vim_runtime/install.sh
```

#### 快捷键
- `jk` = ESC
- `<leader> + w` = 快速保存
- `<leader> + enter` = 禁用突出显示
- `Ctrl + j` = 光标移动到下方窗口
- `Ctrl + k` = 光标移动到上方窗口
- `Ctrl + h` = 光标移动到左边窗口
- `Ctrl + l` = 光标移动到右边窗口
- `Alt + j` = 将当前行移动到下一行
- `Alt + k` = 将当前行移动上两行
- `<leader> + bd` = 关闭当前缓冲区
- `<leader> + ba` = 关闭所有缓冲区
- `<leader> + l` = 切换到下一个缓冲区
- `<leader> + h` = 切换到上一个缓冲区
- `<leader> + tn` = 创建新的选项卡
- `<leader> + to` = 仅保留当前选项卡
- `<leader> + tc` = 关闭当前选项卡 
- `<leader> + tm` = 移动当前选项卡
- `<leader> + tt` = 切换到下一个选项卡
- `<leader> + tl` = 切换到上一次访问的选项卡
- `<leader> + te` = 使用当前缓冲区的路径打开一个新选项卡
- `<leader> + cd` = 将CWD切换到打开缓冲区的目录
- `<leader> + ss` = 开启或关闭拼写检查
- `<leader> + sn` = 跳转到下一个拼写错误的单词
- `<leader> + sp` = 跳转到上一个拼写错误的单词
- `<leader> + sa` = 将当前单词标记为正确的拼写
- `<leader> + s?` = 显示当前单词的拼写建议 
- `<leader> + m` = 删除 Windows ^M - 当编码混乱时
- `<leader> + q` = 快速打开缓冲区
- `<leader> + x` = 快速打开markdown缓冲区
- `<leader> + pp` = 打开和关闭粘贴模式

#### 增强技能
- 在命令模式下`:W`可以使用sudo方式保存文件
- 在视觉模式下可以使用`*`或`#`键搜索选中内容

