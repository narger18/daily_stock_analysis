# 二次开发指南

## 目录结构

```
daily_stock_analysis/
├── custom/                    # 你的自定义模块（不会被上游覆盖）
│   ├── strategies/           # 自定义策略
│   │   └── my_strategy.yaml
│   ├── agents/               # 自定义 Agent
│   └── extensions/           # 自定义扩展
├── local_config/             # 本地配置（不提交）
│   └── .env.local
├── patches/                   # 补丁文件
└── CHANGES.md                # 你的修改记录
```

## 工作流程

### 1. 添加自定义策略
将策略 YAML 文件放入 `custom/strategies/` 目录，然后在 `.env` 中配置：
```
AGENT_SKILL_DIR=custom/strategies
```

### 2. 修改核心代码
- 优先通过继承/扩展方式
- 在 `custom/` 目录创建覆盖模块
- 使用配置项而非修改源码

### 3. 同步上游更新
```bash
./sync-upstream.sh
```

### 4. 解决冲突
如果合并时出现冲突：
```bash
# 查看冲突文件
git status

# 编辑冲突文件，解决冲突
# 然后提交
git add .
git commit -m "merge upstream, resolve conflicts"
```

## 最佳实践

1. **不要修改 `src/` 核心代码** - 优先通过配置扩展
2. **自定义代码放 `custom/`** - 便于追踪和管理
3. **定期同步上游** - 每周至少一次
4. **记录修改内容** - 在 `CHANGES.md` 中记录
5. **提交到你的 Fork** - 不要直接提交到上游

## 配置优先级

```
.env.local > .env > .env.example
custom/strategies/ > strategies/
```
