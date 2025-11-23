# GitHub 创建仓库并连接 - 详细步骤

## 📋 完整流程

### 第一步：在 GitHub 创建仓库

#### 1. 登录 GitHub

1. 打开浏览器，访问 [https://github.com](https://github.com)
2. 如果还没有账户，点击 "Sign up" 注册
3. 如果已有账户，点击 "Sign in" 登录

#### 2. 创建新仓库

1. **点击创建按钮**
   - 登录后，点击右上角的 **"+"** 图标
   - 在下拉菜单中选择 **"New repository"**

2. **填写仓库信息**
   
   **Repository name（仓库名称）**：
   - 输入：`referee-app`（或您喜欢的名称）
   - 建议使用小写字母和连字符
   
   **Description（描述）**（可选）：
   - 输入：`裁判应用 - 用于管理比赛和裁判指派的跨平台应用`
   
   **Visibility（可见性）**：
   - **Public（公开）**：任何人都可以看到您的代码
   - **Private（私有）**：只有您和您授权的人可以看到
   - 根据您的需要选择
   
   **重要：不要勾选以下选项**：
   - ❌ 不要勾选 "Add a README file"（本地已有 README）
   - ❌ 不要勾选 "Add .gitignore"（本地已有 .gitignore）
   - ❌ 不要勾选 "Choose a license"（可以稍后添加）

3. **创建仓库**
   - 点击绿色的 **"Create repository"** 按钮

#### 3. 获取仓库 URL

创建成功后，GitHub 会显示一个页面，上面有仓库的 URL。

您会看到两种 URL：

**HTTPS URL**（推荐新手）：
```
https://github.com/YOUR_USERNAME/referee-app.git
```

**SSH URL**（需要配置 SSH key）：
```
git@github.com:YOUR_USERNAME/referee-app.git
```

**复制 HTTPS URL**（我们使用这个）

---

### 第二步：连接本地仓库到 GitHub

#### 1. 打开终端

在项目目录中打开终端：

```bash
cd "referee app demo"
```

#### 2. 添加远程仓库

**替换 `YOUR_USERNAME` 为您的 GitHub 用户名**

```bash
# 添加远程仓库（使用 HTTPS）
git remote add origin https://github.com/YOUR_USERNAME/referee-app.git
```

**示例**（如果您的用户名是 `robert`）：
```bash
git remote add origin https://github.com/robert/referee-app.git
```

#### 3. 验证远程仓库

```bash
# 查看远程仓库
git remote -v
```

应该显示：
```
origin  https://github.com/YOUR_USERNAME/referee-app.git (fetch)
origin  https://github.com/YOUR_USERNAME/referee-app.git (push)
```

---

### 第三步：推送代码到 GitHub

#### 1. 确保主分支名为 main

```bash
git branch -M main
```

#### 2. 首次推送

```bash
git push -u origin main
```

**如果提示输入用户名和密码**：

- **用户名**：输入您的 GitHub 用户名
- **密码**：**不要输入账户密码**，而是使用 **Personal Access Token**

#### 3. 创建 Personal Access Token（如果需要）

如果 GitHub 要求输入密码，您需要创建 Personal Access Token：

1. **打开 GitHub 设置**
   - 点击右上角头像 → **Settings**

2. **进入 Developer settings**
   - 左侧菜单最下方 → **Developer settings**

3. **创建 Token**
   - 点击 **Personal access tokens** → **Tokens (classic)**
   - 点击 **Generate new token** → **Generate new token (classic)**

4. **配置 Token**
   - **Note（备注）**：输入 `referee-app`（或任何描述）
   - **Expiration（过期时间）**：选择过期时间（建议 90 天或 No expiration）
   - **Select scopes（选择权限）**：
     - ✅ 勾选 **`repo`**（完整仓库访问权限）
   - 点击 **Generate token**

5. **复制 Token**
   - **重要**：Token 只显示一次，请立即复制
   - 保存到安全的地方

6. **使用 Token**
   - 推送时，密码输入框输入这个 Token（不是账户密码）

---

## 🎯 完整命令示例

假设您的 GitHub 用户名是 `robert`，仓库名是 `referee-app`：

```bash
# 1. 进入项目目录
cd "referee app demo"

# 2. 添加远程仓库
git remote add origin https://github.com/robert/referee-app.git

# 3. 验证远程仓库
git remote -v

# 4. 确保主分支名为 main
git branch -M main

# 5. 推送代码
git push -u origin main
```

---

## ✅ 验证是否成功

### 1. 检查远程仓库

```bash
git remote -v
```

应该显示您的 GitHub 仓库 URL。

### 2. 在 GitHub 查看

1. 打开浏览器，访问您的 GitHub 仓库页面
2. 应该能看到所有项目文件
3. 应该能看到提交历史

### 3. 测试推送

```bash
# 创建一个测试文件
echo "# 测试" >> test.md
git add test.md
git commit -m "test: 测试推送"
git push

# 在 GitHub 上查看是否出现 test.md 文件
```

---

## 🔐 认证方式选择

### 方式 1: HTTPS + Personal Access Token（推荐新手）

**优点**：
- ✅ 设置简单
- ✅ 不需要配置 SSH key

**缺点**：
- ⚠️ 每次推送需要输入用户名和 Token（或配置 credential helper）

**配置 credential helper（可选）**：
```bash
# macOS
git config --global credential.helper osxkeychain

# 之后推送时输入一次用户名和 Token，系统会记住
```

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

# 6. 修改远程仓库 URL 为 SSH
git remote set-url origin git@github.com:YOUR_USERNAME/referee-app.git
```

---

## 🚨 常见问题

### 问题 1: "remote origin already exists"

**错误信息**：
```
fatal: remote origin already exists
```

**解决方法**：
```bash
# 删除现有的远程仓库
git remote remove origin

# 重新添加
git remote add origin https://github.com/YOUR_USERNAME/referee-app.git
```

### 问题 2: "Authentication failed"

**错误信息**：
```
remote: Support for password authentication was removed
```

**解决方法**：
- 使用 Personal Access Token 代替密码
- 参考上面的 "创建 Personal Access Token" 步骤

### 问题 3: "Permission denied"

**错误信息**：
```
Permission denied (publickey)
```

**解决方法**：
- 如果使用 SSH，确保已配置 SSH key
- 如果使用 HTTPS，确保使用 Personal Access Token

### 问题 4: "Repository not found"

**错误信息**：
```
remote: Repository not found
```

**解决方法**：
- 检查仓库名称是否正确
- 检查仓库是否存在
- 检查是否有访问权限

---

## 📝 后续使用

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

---

## 🎉 完成！

如果一切顺利，您应该能够：

1. ✅ 在 GitHub 看到您的仓库
2. ✅ 看到所有项目文件
3. ✅ 看到提交历史
4. ✅ 可以推送和拉取代码

---

## 📚 相关文档

- [Git 版本管理指南](Git版本管理指南.md)
- [GitHub 设置指南](GitHub设置指南.md)

---

**最后更新**: 2025-01-21

