# GitHub 设置指南

## 📋 快速设置步骤

### 1. 在 GitHub 创建仓库

1. **访问 GitHub**
   - 打开 [https://github.com](https://github.com)
   - 登录您的账户

2. **创建新仓库**
   - 点击右上角 "+" → "New repository"
   - 填写仓库信息：
     - **Repository name**: `referee-app`（或您喜欢的名称）
     - **Description**: `裁判应用 - 用于管理比赛和裁判指派的跨平台应用`
     - **Visibility**: 
       - **Public** - 公开（任何人都可以看到）
       - **Private** - 私有（只有您可以看到）
     - **不要勾选** "Initialize this repository with a README"（因为本地已有文件）
   - 点击 "Create repository"

3. **获取仓库 URL**
   - 创建后，GitHub 会显示仓库 URL
   - 复制 HTTPS URL（例如：`https://github.com/YOUR_USERNAME/referee-app.git`）
   - 或 SSH URL（例如：`git@github.com:YOUR_USERNAME/referee-app.git`）

### 2. 连接本地仓库到 GitHub

```bash
cd "referee app demo"

# 添加远程仓库（替换 YOUR_USERNAME 和 YOUR_REPO_NAME）
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# 或者使用 SSH（如果已配置 SSH key）
git remote add origin git@github.com:YOUR_USERNAME/YOUR_REPO_NAME.git

# 查看远程仓库
git remote -v
```

### 3. 推送代码到 GitHub

```bash
# 确保主分支名为 main
git branch -M main

# 首次推送
git push -u origin main

# 后续推送
git push
```

---

## 🔐 认证方式

### 方式 1: HTTPS（推荐新手）

**优点**：
- ✅ 设置简单
- ✅ 不需要配置 SSH key

**缺点**：
- ⚠️ 每次推送需要输入用户名和密码（或使用 Personal Access Token）

**使用 Personal Access Token**：
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. 点击 "Generate new token"
3. 选择权限：`repo`（完整仓库访问权限）
4. 生成后复制 token
5. 推送时使用 token 作为密码

### 方式 2: SSH（推荐）

**优点**：
- ✅ 不需要每次输入密码
- ✅ 更安全

**缺点**：
- ⚠️ 需要配置 SSH key

**配置 SSH key**：
```bash
# 1. 生成 SSH key（如果还没有）
ssh-keygen -t ed25519 -C "your_email@example.com"

# 2. 启动 ssh-agent
eval "$(ssh-agent -s)"

# 3. 添加 SSH key
ssh-add ~/.ssh/id_ed25519

# 4. 复制公钥
cat ~/.ssh/id_ed25519.pub

# 5. 在 GitHub 添加 SSH key
# GitHub → Settings → SSH and GPG keys → New SSH key
# 粘贴公钥内容
```

---

## 📝 常用命令

### 查看远程仓库

```bash
# 查看远程仓库列表
git remote -v

# 查看远程仓库详细信息
git remote show origin
```

### 修改远程仓库 URL

```bash
# 修改为 HTTPS
git remote set-url origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# 修改为 SSH
git remote set-url origin git@github.com:YOUR_USERNAME/YOUR_REPO_NAME.git
```

### 推送代码

```bash
# 推送到主分支
git push

# 推送到指定分支
git push origin main

# 强制推送（谨慎使用）
git push --force
```

### 拉取代码

```bash
# 拉取最新代码
git pull

# 获取远程更新（不合并）
git fetch
```

---

## 🚀 后续工作流程

### 日常开发流程

```bash
# 1. 开始工作前，拉取最新代码
git pull

# 2. 进行开发...

# 3. 查看更改
git status
git diff

# 4. 添加更改
git add .

# 5. 提交更改
git commit -m "feat: 完成任务描述"

# 6. 推送到 GitHub
git push
```

### 完成任务后

```bash
# 完成任务后
git add .
git commit -m "feat: 完成任务 1.2 - 数据库表结构和 RLS 策略"
git push
```

---

## ⚠️ 注意事项

### 不要提交敏感信息

以下内容**不要**提交到 GitHub：

- ❌ Supabase URL 和 Key（已在 `.gitignore` 中）
- ❌ 密码和 API 密钥
- ❌ 个人隐私信息
- ❌ `start.sh`（包含真实配置，已在 `.gitignore` 中）

### 已配置忽略的文件

- ✅ `.env` 文件
- ✅ `start.sh`（包含真实配置）
- ✅ 构建产物（`build/`, `.dart_tool/` 等）
- ✅ 临时文件

### 使用示例文件

- ✅ `start.sh.example` - 启动脚本示例（已提交）
- ✅ 团队成员可以复制此文件为 `start.sh` 并填入自己的配置

---

## 🔍 验证设置

### 检查远程仓库

```bash
git remote -v
```

应该显示：
```
origin  https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git (fetch)
origin  https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git (push)
```

### 测试推送

```bash
# 创建一个测试提交
echo "# 测试" >> test.md
git add test.md
git commit -m "test: 测试推送"
git push

# 在 GitHub 上查看是否成功
```

---

## 📚 相关文档

- [Git 版本管理指南](Git版本管理指南.md) - 详细的 Git 使用指南
- [README.md](README.md) - 项目说明

---

**最后更新**: 2025-01-21

