# Supabase 配置信息说明

## 您需要哪些信息？

### ✅ 需要的信息（2个）

#### 1. **Project URL**（项目 URL）✅ 必需

**在哪里找**：
- Supabase Dashboard → Settings（设置）→ API
- 找到 "Project URL"
- 格式：`https://xxxxx.supabase.co`

**示例**：
```
https://abcdefghijklmnop.supabase.co
```

**用途**：告诉应用连接到哪个 Supabase 项目

---

#### 2. **Publishable key (anon public key)**（匿名公开密钥）✅ 必需

**在哪里找**：
- Supabase Dashboard → Settings（设置）→ API
- 找到 "Project API keys"
- 找到 **"anon" "public"** 这一行
- 点击 "Reveal" 或 "Show" 显示完整密钥
- 格式：一长串字符，以 `eyJ...` 开头

**示例**：
```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYzODk2ODAwMCwiZXhwIjoxOTU0NTQ0MDAwfQ.xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

**用途**：前端应用访问 Supabase 的公开密钥（安全，可以放在前端代码中）

---

### ❌ 不需要的信息

#### **Secret keys**（密钥）❌ 不需要

**包括**：
- `service_role` key（服务角色密钥）
- `JWT Secret`（JWT 密钥）

**为什么不需要**：
- 这些是**后端专用**的密钥
- **绝对不能**放在前端代码中
- 我们只使用前端，所以不需要

**安全提示**：
- ⚠️ 如果看到 "Secret" 或 "service_role"，**不要使用**
- ✅ 只使用 "anon" "public" key

---

## 如何获取配置信息

### 步骤 1: 登录 Supabase

1. 访问 [https://supabase.com](https://supabase.com)
2. 登录您的账户

### 步骤 2: 选择项目

1. 在项目列表中选择您的项目（或创建新项目）
2. 进入项目 Dashboard

### 步骤 3: 找到 API 设置

1. 点击左侧菜单的 **"Settings"**（设置）
2. 点击 **"API"** 子菜单

### 步骤 4: 复制信息

您会看到：

```
Project URL
https://abcdefghijklmnop.supabase.co
[Copy]

Project API keys
┌─────────────────────────────────────────┐
│ anon        public    eyJhbGci...       │
│             [Reveal]                    │
└─────────────────────────────────────────┘
┌─────────────────────────────────────────┐
│ service_role  secret   xxxxxxxxxx...    │
│               [Reveal]                   │
└─────────────────────────────────────────┘
```

**您需要**：
- ✅ **Project URL** - 复制这个
- ✅ **anon public** - 点击 "Reveal"，复制这个
- ❌ **service_role** - **不要复制这个**

---

## 配置到脚本中

### 方法 1: 直接编辑脚本（推荐）

编辑 `start.sh` 文件，修改这两行：

```bash
SUPABASE_URL="https://your-project-id.supabase.co"  # 替换为您的 URL
SUPABASE_ANON_KEY="your-anon-key-here"              # 替换为您的 anon key
```

### 方法 2: 使用环境变量

在终端中设置：

```bash
export SUPABASE_URL="https://your-project-id.supabase.co"
export SUPABASE_ANON_KEY="your-anon-key-here"
./start.sh
```

---

## 信息对比表

| 信息类型 | 是否需要 | 在哪里找 | 安全级别 |
|---------|---------|---------|---------|
| **Project URL** | ✅ 必需 | Settings → API → Project URL | 公开，安全 |
| **anon public key** | ✅ 必需 | Settings → API → anon public | 公开，安全 |
| **service_role key** | ❌ 不需要 | Settings → API → service_role | 私密，危险 |
| **JWT Secret** | ❌ 不需要 | Settings → API → JWT Secret | 私密，危险 |

---

## 安全说明

### ✅ 可以放在前端的信息

- **Project URL** - 公开的，可以放在前端
- **anon public key** - 公开的，可以放在前端

**为什么安全**：
- 这些是**公开密钥**
- Supabase 设计为可以放在前端
- 有 RLS（行级安全）保护数据

### ❌ 绝对不能放在前端的信息

- **service_role key** - 这是管理员密钥
- **JWT Secret** - 这是签名密钥

**为什么危险**：
- 这些是**私密密钥**
- 如果泄露，可以完全控制数据库
- 必须只放在后端服务器

---

## 快速检查清单

配置前，确认您有：

- [ ] ✅ Project URL（格式：`https://xxx.supabase.co`）
- [ ] ✅ anon public key（格式：`eyJ...` 开头）
- [ ] ❌ 没有使用 service_role key
- [ ] ❌ 没有使用 JWT Secret

---

## 配置示例

### 正确的配置 ✅

```bash
# start.sh
SUPABASE_URL="https://abcdefghijklmnop.supabase.co"
SUPABASE_ANON_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

### 错误的配置 ❌

```bash
# ❌ 不要这样做！
SUPABASE_URL="https://abcdefghijklmnop.supabase.co"
SUPABASE_ANON_KEY="service_role_key_here"  # ❌ 这是错误的！
```

---

## 总结

**您只需要 2 个信息**：
1. ✅ **Project URL** - 项目地址
2. ✅ **anon public key** - 匿名公开密钥

**您不需要**：
- ❌ service_role key
- ❌ JWT Secret
- ❌ 其他 Secret keys

**获取位置**：
- Supabase Dashboard → Settings → API

---

**最后更新**: 2025-01-21

