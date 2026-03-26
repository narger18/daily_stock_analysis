#!/bin/bash
# 二次开发环境配置脚本
# 执行前请先在 GitHub 上 Fork 原仓库

PROJECT_DIR="/home/narger/.openclaw/workspace/research/daily_stock_analysis"
YOUR_GITHUB_USER="narger-cmd"  # 修改为你的 GitHub 用户名

cd "$PROJECT_DIR"

echo "=== 配置 Git 多远程仓库 ==="

# 1. 备份当前配置
cp .git/config .git/config.bak

# 2. 设置你的 Fork 为 origin
echo "设置 origin 为你的 Fork..."
git remote set-url origin "https://github.com/${YOUR_GITHUB_USER}/daily_stock_analysis.git"

# 3. 添加原作者仓库为 upstream
echo "添加 upstream 为原仓库..."
git remote add upstream https://github.com/ZhuLinsen/daily_stock_analysis.git 2>/dev/null || \
    git remote set-url upstream https://github.com/ZhuLinsen/daily_stock_analysis.git

# 4. 禁止直接推送到 upstream
git remote set-url --push upstream no_push

# 5. 验证配置
echo ""
echo "=== 远程仓库配置 ==="
git remote -v

echo ""
echo "=== 创建开发分支 ==="
# 6. 创建开发分支
git checkout -b your-dev 2>/dev/null || git checkout your-dev

echo ""
echo "=== 配置完成 ==="
echo ""
echo "下一步操作："
echo "1. 在 GitHub 创建你的 Fork: https://github.com/ZhuLinsen/daily_stock_analysis"
echo "2. 推送开发分支: git push -u origin your-dev"
echo "3. 在你的 Fork 创建 Pull Request 合并上游更新"
