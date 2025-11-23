#!/bin/bash

# GitHub 快速连接脚本
# 使用方法：./快速连接GitHub.sh YOUR_USERNAME YOUR_REPO_NAME

echo "=========================================="
echo "GitHub 快速连接脚本"
echo "=========================================="
echo ""

# 检查参数
if [ -z "$1" ] || [ -z "$2" ]; then
    echo "使用方法: ./快速连接GitHub.sh YOUR_USERNAME YOUR_REPO_NAME"
    echo ""
    echo "示例: ./快速连接GitHub.sh robert referee-app"
    echo ""
    exit 1
fi

USERNAME=$1
REPO_NAME=$2
REPO_URL="https://github.com/${USERNAME}/${REPO_NAME}.git"

echo "配置信息:"
echo "  用户名: $USERNAME"
echo "  仓库名: $REPO_NAME"
echo "  仓库URL: $REPO_URL"
echo ""

# 检查是否已有远程仓库
if git remote -v | grep -q "origin"; then
    echo "⚠️  检测到已存在远程仓库 'origin'"
    read -p "是否删除并重新添加? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git remote remove origin
        echo "✅ 已删除现有远程仓库"
    else
        echo "❌ 取消操作"
        exit 1
    fi
fi

# 添加远程仓库
echo "正在添加远程仓库..."
git remote add origin "$REPO_URL"

if [ $? -eq 0 ]; then
    echo "✅ 远程仓库添加成功"
else
    echo "❌ 远程仓库添加失败"
    exit 1
fi

# 验证远程仓库
echo ""
echo "验证远程仓库:"
git remote -v

# 确保主分支名为 main
echo ""
echo "确保主分支名为 main..."
git branch -M main

# 提示推送
echo ""
echo "=========================================="
echo "下一步: 推送代码到 GitHub"
echo "=========================================="
echo ""
echo "运行以下命令推送代码:"
echo "  git push -u origin main"
echo ""
echo "如果提示输入用户名和密码:"
echo "  - 用户名: 输入您的 GitHub 用户名"
echo "  - 密码: 输入 Personal Access Token（不是账户密码）"
echo ""
echo "如何创建 Personal Access Token:"
echo "  GitHub → Settings → Developer settings → Personal access tokens"
echo "  → Tokens (classic) → Generate new token"
echo "  → 勾选 'repo' 权限 → Generate token"
echo ""

