#!/bin/bash
# 同步上游更新脚本

PROJECT_DIR="/home/narger/.openclaw/workspace/research/daily_stock_analysis"
cd "$PROJECT_DIR"

echo "=== 同步上游更新 ==="
echo "时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# 1. 暂存本地修改（如果有）
if ! git diff-index --quiet HEAD --; then
    echo "暂存本地修改..."
    git stash push -m "auto-stash-$(date +%Y%m%d%H%M%S)"
    STASHED=true
else
    STASHED=false
fi

# 2. 拉取上游最新代码
echo "拉取上游更新..."
git fetch upstream

# 3. 切换到 main 分支
echo "切换到 main 分支..."
git checkout main 2>/dev/null || git checkout -b main

# 4. 合并上游更新
echo "合并上游 main 分支..."
git merge upstream/main --no-edit

# 5. 推送到你的 Fork
echo "推送到你的 Fork..."
git push origin main

# 6. 切换回开发分支并合并更新
if git rev-parse --verify your-dev >/dev/null 2>&1; then
    echo "切换到 your-dev 分支..."
    git checkout your-dev
    
    echo "合并 main 到 your-dev..."
    git merge main --no-edit
    
    echo "推送 your-dev..."
    git push origin your-dev
fi

# 7. 恢复暂存的修改
if [ "$STASHED" = true ]; then
    echo "恢复暂存的修改..."
    git stash pop
fi

echo ""
echo "=== 同步完成 ==="
echo ""
echo "当前分支: $(git branch --show-current)"
echo "最新提交: $(git log -1 --oneline)"
