#!/bin/bash

# 定义存储子模块信息的数组
declare -a submodules

# 遍历所有子模块目录
for submodule_path in plugged/*/; do
    # 进入子模块目录
    cd "$submodule_path"

    # 获取子模块的远程仓库 URL
    submodule_url=$(git config --get remote.origin.url)

    # 获取子模块的相对路径
    submodule_rel_path="plugged/${submodule_path#plugged/}"

    # 添加子模块信息到数组
    submodules+=("$submodule_url $submodule_rel_path")

    # 返回主仓库目录
    cd - > /dev/null
done

# 打印子模块信息数组
for submodule in "${submodules[@]}"; do
    echo "$submodule"
done

# 遍历子模块数组
for submodule in "${submodules[@]}"; do
    # 拆分子模块信息为仓库链接和路径
    IFS=' ' read -ra submodule_info <<< "$submodule"
    submodule_url=${submodule_info[0]}
    submodule_path=${submodule_info[1]}

    # 执行git submodule add命令添加子模块
    git submodule add "$submodule_url" "$submodule_path"
done