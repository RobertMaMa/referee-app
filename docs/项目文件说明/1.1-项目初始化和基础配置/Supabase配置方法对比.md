# Supabase 配置方法对比

## 两种配置方法

### 方法 1: 使用编译时参数（推荐，简单）

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://your-project-id.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key-here
```

### 方法 2: 使用环境变量

```bash
export SUPABASE_URL="https://your-project-id.supabase.co"
export SUPABASE_ANON_KEY="your-anon-key-here"
flutter run
```

---

## 主要区别

### 1. **使用方式不同**

#### 方法 1: 编译时参数
- **每次运行都要输入参数**
- 参数直接写在命令里
- 可以创建脚本文件，一次配置，多次使用

#### 方法 2: 环境变量
- **设置一次，多次使用**
- 设置后，在当前终端窗口一直有效
- 关闭终端后需要重新设置

### 2. **作用范围不同**

#### 方法 1: 编译时参数
- **只对当前命令有效**
- 每次运行都要指定
- 更精确控制

#### 方法 2: 环境变量
- **对整个终端会话有效**
- 设置一次，所有命令都能用
- 关闭终端后失效

### 3. **灵活性不同**

#### 方法 1: 编译时参数
- ✅ **可以为不同运行指定不同配置**
  - 开发环境：`--dart-define=SUPABASE_URL=https://dev.supabase.co`
  - 生产环境：`--dart-define=SUPABASE_URL=https://prod.supabase.co`
- ✅ **可以创建多个启动脚本**
  - `start-dev.sh` - 开发环境
  - `start-prod.sh` - 生产环境

#### 方法 2: 环境变量
- ⚠️ **一次只能设置一个值**
- 如果要切换环境，需要重新设置
- 适合单一环境使用

### 4. **安全性不同**

#### 方法 1: 编译时参数
- ✅ **不会泄露到其他程序**
- ✅ **只在编译时使用**
- ✅ **不会污染系统环境**

#### 方法 2: 环境变量
- ⚠️ **可能被其他程序读取**
- ⚠️ **在终端会话中可见**
- ⚠️ **可能意外泄露**

### 5. **持久性不同**

#### 方法 1: 编译时参数
- ✅ **可以保存到脚本文件**
- ✅ **版本控制友好**（脚本可以提交，但敏感信息不提交）
- ✅ **团队协作方便**

#### 方法 2: 环境变量
- ❌ **不能持久保存**（除非写入配置文件）
- ❌ **每次打开终端都要重新设置**
- ⚠️ **如果写入 `.bashrc` 等文件，会一直有效**

---

## 使用场景推荐

### 推荐使用方法 1（编译时参数）的情况：

✅ **开发阶段** - 简单直接  
✅ **需要切换环境** - 开发/测试/生产  
✅ **团队协作** - 可以共享脚本模板  
✅ **CI/CD 流程** - 自动化构建  
✅ **安全性要求高** - 不污染环境变量  

### 推荐使用方法 2（环境变量）的情况：

✅ **快速测试** - 临时使用  
✅ **单一环境** - 只用一个 Supabase 项目  
✅ **个人开发** - 不需要切换环境  

---

## 实际使用建议

### 最佳实践：使用方法 1 + 脚本

创建启动脚本 `start.sh`：

```bash
#!/bin/bash
flutter run \
  --dart-define=SUPABASE_URL=https://your-project-id.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key-here
```

**优点**：
- ✅ 一次配置，多次使用
- ✅ 可以创建多个脚本（dev.sh, prod.sh）
- ✅ 版本控制友好
- ✅ 团队可以共享脚本模板

### 快速测试：使用方法 2

```bash
export SUPABASE_URL="https://your-project-id.supabase.co"
export SUPABASE_ANON_KEY="your-anon-key-here"
flutter run
```

**优点**：
- ✅ 设置简单
- ✅ 适合快速测试

---

## 代码层面

两种方法在代码中读取方式相同：

```dart
// lib/config/app_config.dart
static const String supabaseUrl = String.fromEnvironment(
  'SUPABASE_URL',
  defaultValue: 'https://your-project.supabase.co',
);
```

**区别**：
- 方法 1: `--dart-define` 直接传递给 `fromEnvironment`
- 方法 2: `export` 设置环境变量，`fromEnvironment` 自动读取

---

## 总结对比表

| 特性 | 方法 1: 编译时参数 | 方法 2: 环境变量 |
|------|------------------|-----------------|
| **使用方式** | 每次运行指定 | 设置一次，多次使用 |
| **作用范围** | 单次命令 | 整个终端会话 |
| **灵活性** | ⭐⭐⭐⭐⭐ 高 | ⭐⭐⭐ 中 |
| **安全性** | ⭐⭐⭐⭐⭐ 高 | ⭐⭐⭐ 中 |
| **持久性** | ⭐⭐⭐⭐⭐ 可保存脚本 | ⭐⭐ 临时 |
| **推荐度** | ⭐⭐⭐⭐⭐ 推荐 | ⭐⭐⭐ 适合快速测试 |

---

## 我的建议

**对于您的项目，推荐使用方法 1（编译时参数）+ 启动脚本**：

1. **创建启动脚本** `start.sh`
2. **一次配置，多次使用**
3. **可以创建多个脚本**（开发/生产环境）
4. **更安全、更灵活**

---

**最后更新**: 2025-01-21

