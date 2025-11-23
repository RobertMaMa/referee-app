# 推送代码到 GitHub

## ✅ 远程仓库已连接

您的本地仓库已成功连接到 GitHub：

**仓库 URL**: https://github.com/RobertMaMa/referee-app.git

## 📤 推送代码

### 方法 1: 使用命令行（推荐）

```bash
cd "referee app demo"
git push -u origin main
```

### 如果提示输入用户名和密码

**重要**：GitHub 不再支持账户密码，需要使用 **Personal Access Token**

#### 创建 Personal Access Token

1. **打开 GitHub 设置**
   - 访问：https://github.com/settings/tokens
   - 或：GitHub → 右上角头像 → Settings → Developer settings → Personal access tokens → Tokens (classic)

2. **创建新 Token**
   - 点击 "Generate new token" → "Generate new token (classic)"

3. **配置 Token**
   - **Note（备注）**：`referee-app`（或任何描述）
   - **Expiration（过期时间）**：选择过期时间（建议 90 天或 No expiration）
   - **Select scopes（选择权限）**：
     - ✅ 勾选 **`repo`**（完整仓库访问权限）
   - 点击 "Generate token"

4. **复制 Token**
   - **重要**：Token 只显示一次，请立即复制并保存

5. **使用 Token**
   - 推送时：
     - **用户名**：输入 `RobertMaMa`
     - **密码**：输入刚才复制的 Token（不是账户密码）

### 配置 credential helper（可选，避免每次输入）

```bash
# macOS
git config --global credential.helper osxkeychain

# 之后推送时输入一次用户名和 Token，系统会记住
```

## 🔍 验证推送是否成功

推送成功后：

1. **在浏览器访问**：https://github.com/RobertMaMa/referee-app
2. **应该能看到**：
   - ✅ 所有项目文件
   - ✅ 提交历史（3 个提交）
   - ✅ README.md 文件

## 📝 提交历史

推送后，GitHub 上应该能看到以下提交：

1. `feat: 初始化项目 - 任务 1.1 完成`
2. `docs: 添加 GitHub 设置指南和启动脚本示例`
3. `docs: 添加 GitHub 创建仓库详细步骤和快速连接脚本`

## 🚀 后续使用

### 日常推送

```bash
# 添加更改
git add .

# 提交更改
git commit -m "feat: 完成任务描述"

# 推送到 GitHub
git push
```

### 拉取更新

```bash
# 从 GitHub 拉取最新代码
git pull
```

## ⚠️ 注意事项

### 不要提交敏感信息

以下文件已在 `.gitignore` 中，不会被推送：

- ✅ `start.sh` - 包含真实的 Supabase 配置
- ✅ `.env` 文件
- ✅ 构建产物

### 使用示例文件

- ✅ `start.sh.example` - 启动脚本示例（已提交）
- 团队成员可以复制此文件为 `start.sh` 并填入自己的配置

---

**最后更新**: 2025-01-21

