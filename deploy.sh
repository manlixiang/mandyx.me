#!/bin/bash
# ===========================================
# 部署脚本 - 推送到 GitHub
# 使用方法: ./deploy.sh YOUR_GITHUB_USERNAME REPO_NAME
# ===========================================

set -e

USERNAME=${1:-"your-username"}
REPO=${2:-"mandy-xiang.github.io"}

echo "🚀 准备部署到 GitHub..."
echo "   用户名: $USERNAME"
echo "   仓库: $REPO"
echo ""

# 检查是否已经是 git 仓库
if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    git branch -M main
fi

# 添加所有文件
echo "📝 添加文件..."
git add .

# 询问提交信息
echo ""
read -p "请输入提交信息 (回车使用默认): " COMMIT_MSG
COMMIT_MSG=${COMMIT_MSG:-"update: 网站内容更新"}

# 提交
echo "💾 提交更改..."
git commit -m "$COMMIT_MSG" || echo "没有新的更改需要提交"

# 添加远程仓库
REMOTE_URL="https://github.com/${USERNAME}/${REPO}.git"
if ! git remote | grep -q "origin"; then
    echo "🔗 添加远程仓库..."
    git remote add origin "$REMOTE_URL"
fi

# 推送
echo "⬆️  推送到 GitHub..."
git push -u origin main

echo ""
echo "✅ 部署完成！"
echo ""
echo "📍 下一步:"
echo "   1. 访问 https://github.com/${USERNAME}/${REPO}/settings/pages"
echo "   2. 确认 Pages 设置 (Source: main branch)"
echo "   3. 等待 1-3 分钟后访问 https://${USERNAME}.github.io/${REPO}/"
echo ""
echo "🌐 绑定自定义域名请参考 README.md"
