# Git 和 GitHub 版本管理指南

## 📋 目录

- [快速开始](#快速开始)
- [Git 基础命令](#git-基础命令)
- [GitHub 设置](#github-设置)
- [工作流程](#工作流程)
- [提交规范](#提交规范)
- [分支管理](#分支管理)
- [常见问题](#常见问题)

---

## 快速开始

### 1. 初始化 Git 仓库

```bash
cd "referee app demo"
git init
```

### 2. 配置 Git 用户信息（如果还没有）

```bash
git config user.name "您的姓名"
git config user.email "您的邮箱"
```

### 3. 添加文件到暂存区

```bash
git add .
```

### 4. 创建初始提交

```bash
git commit -m "feat: 初始化项目 - 任务 1.1 完成"
```

### 5. 在 GitHub 创建仓库

1. 访问 [GitHub](https://github.com)
2. 点击右上角 "+" → "New repository"
3. 填写仓库信息：
   - **Repository name**: `referee-app`（或您喜欢的名称）
   - **Description**: 裁判应用 - 用于管理比赛和裁判指派的跨平台应用
   - **Visibility**: Public 或 Private（根据您的需要）
   - **不要**勾选 "Initialize this repository with a README"（因为本地已有文件）
4. 点击 "Create repository"

### 6. 连接本地仓库到 GitHub

```bash
# 添加远程仓库（替换 YOUR_USERNAME 和 YOUR_REPO_NAME）
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# 或者使用 SSH（如果已配置 SSH key）
git remote add origin git@github.com:YOUR_USERNAME/YOUR_REPO_NAME.git
```

### 7. 推送到 GitHub

```bash
# 推送主分支
git branch -M main
git push -u origin main
```

---

## Git 基础命令

### 查看状态

```bash
# 查看当前状态
git status

# 查看提交历史
git log

# 查看简洁的提交历史
git log --oneline
```

### 添加和提交

```bash
# 添加所有更改
git add .

# 添加特定文件
git add 文件名

# 提交更改
git commit -m "提交信息"

# 添加并提交（一步完成）
git commit -am "提交信息"
```

### 推送和拉取

```bash
# 推送到远程仓库
git push

# 推送到指定分支
git push origin main

# 从远程仓库拉取
git pull

# 获取远程更新（不合并）
git fetch
```

### 撤销更改

```bash
# 撤销工作区的更改（未 add）
git checkout -- 文件名

# 撤销暂存区的更改（已 add，未 commit）
git reset HEAD 文件名

# 撤销最后一次提交（保留更改）
git reset --soft HEAD~1

# 查看可以撤销的内容
git diff
```

---

## GitHub 设置

### 创建 GitHub 仓库

1. **登录 GitHub**
   - 访问 [https://github.com](https://github.com)
   - 登录您的账户

2. **创建新仓库**
   - 点击右上角 "+" → "New repository"
   - 填写仓库信息

3. **获取仓库 URL**
   - 创建后，GitHub 会显示仓库 URL
   - 复制 HTTPS 或 SSH URL

### 连接本地仓库

```bash
# 添加远程仓库
git remote add origin <仓库URL>

# 查看远程仓库
git remote -v

# 修改远程仓库 URL
git remote set-url origin <新URL>

# 删除远程仓库
git remote remove origin
```

### 推送代码

```bash
# 首次推送
git push -u origin main

# 后续推送
git push
```

---

## 工作流程

### 日常开发流程

```bash
# 1. 开始工作前，拉取最新代码
git pull

# 2. 创建新分支（可选，推荐）
git checkout -b feature/任务名称

# 3. 进行开发...

# 4. 查看更改
git status
git diff

# 5. 添加更改
git add .

# 6. 提交更改
git commit -m "feat: 完成任务描述"

# 7. 推送到远程
git push

# 8. 如果使用了分支，合并到主分支
git checkout main
git merge feature/任务名称
git push
```

### 任务完成后的提交

```bash
# 完成任务后
git add .
git commit -m "feat: 完成任务 1.2 - 数据库表结构和 RLS 策略"
git push
```

---

## 提交规范

### 提交信息格式

```
<类型>: <简短描述>

<详细描述（可选）>

<相关任务（可选）>
```

### 提交类型

- **feat**: 新功能
- **fix**: 修复 Bug
- **docs**: 文档更新
- **style**: 代码格式（不影响功能）
- **refactor**: 重构代码
- **test**: 测试相关
- **chore**: 构建过程或辅助工具的变动

### 提交示例

```bash
# 新功能
git commit -m "feat: 完成用户登录功能"

# 修复 Bug
git commit -m "fix: 修复登录页面样式问题"

# 文档更新
git commit -m "docs: 更新 Supabase 配置指南"

# 完成任务
git commit -m "feat: 完成任务 1.2 - 数据库表结构和 RLS 策略"
```

---

## 分支管理

### 创建分支

```bash
# 创建并切换到新分支
git checkout -b feature/任务名称

# 或者使用新命令
git switch -c feature/任务名称
```

### 切换分支

```bash
# 切换到主分支
git checkout main

# 或者
git switch main
```

### 合并分支

```bash
# 切换到主分支
git checkout main

# 合并功能分支
git merge feature/任务名称

# 删除已合并的分支
git branch -d feature/任务名称
```

### 推荐分支策略

- **main** - 主分支，稳定版本
- **develop** - 开发分支（可选）
- **feature/任务名称** - 功能分支，用于开发新功能

---

## 常见问题

### 1. 如何忽略敏感文件？

编辑 `.gitignore` 文件，添加要忽略的文件或目录。

**已配置忽略**：
- `.env` 文件（环境变量）
- `start.sh`（包含 Supabase 配置，建议不提交）
- 构建产物
- 临时文件

### 2. 如何撤销已提交的更改？

```bash
# 撤销最后一次提交（保留更改）
git reset --soft HEAD~1

# 撤销最后一次提交（丢弃更改）
git reset --hard HEAD~1

# 注意：如果已经 push，需要强制推送（谨慎使用）
git push --force
```

### 3. 如何查看文件更改历史？

```bash
# 查看文件的提交历史
git log -- 文件名

# 查看文件的具体更改
git log -p -- 文件名
```

### 4. 如何解决冲突？

```bash
# 1. 拉取最新代码
git pull

# 2. 如果有冲突，Git 会提示
# 3. 打开冲突文件，解决冲突
# 4. 添加解决后的文件
git add .

# 5. 完成合并
git commit
```

### 5. 如何创建标签（版本）？

```bash
# 创建标签
git tag v1.0.0

# 推送标签
git push origin v1.0.0

# 查看所有标签
git tag
```

---

## 安全提示

### ⚠️ 不要提交敏感信息

以下内容**不要**提交到 Git：

- ✅ Supabase URL 和 Key（已在 `.gitignore` 中）
- ✅ 密码和 API 密钥
- ✅ 个人隐私信息
- ✅ 临时文件和构建产物

### ✅ 已配置忽略的文件

- `.env` 文件
- `start.sh`（建议不提交，或移除敏感信息后提交）
- 构建产物（`build/`, `.dart_tool/` 等）

---

## 快速参考

### 日常使用

```bash
# 查看状态
git status

# 添加更改
git add .

# 提交更改
git commit -m "提交信息"

# 推送到远程
git push

# 拉取更新
git pull
```

### 创建新功能

```bash
# 创建功能分支
git checkout -b feature/新功能

# 开发完成后
git add .
git commit -m "feat: 完成新功能"
git push

# 合并到主分支
git checkout main
git merge feature/新功能
git push
```

---

## 下一步

1. ✅ **初始化 Git 仓库** - 已完成
2. ⏳ **在 GitHub 创建仓库**
3. ⏳ **连接本地仓库到 GitHub**
4. ⏳ **推送初始代码**
5. ⏳ **开始使用版本管理**

---

**最后更新**: 2025-01-21

