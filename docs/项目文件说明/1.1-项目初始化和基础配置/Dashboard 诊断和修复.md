# Dashboard 诊断和修复指南

## 问题诊断结果

### 当前状态
- ✅ Dashboard 运行在: http://localhost:5001/#/specs
- ❌ 看不到可视化内容
- ⚠️ MCP 工具显示: `taskProgress: total: 0, completed: 0`
- ✅ 实际任务: 27 个任务，1 个已完成（任务 1.1）

### 问题分析

**主要问题**: Dashboard 无法正确统计和显示任务进度

**可能原因**:
1. **端口不匹配**: Dashboard 在 5001，但 MCP 可能连接到 5000
2. **数据解析问题**: Dashboard 可能无法正确解析 `tasks.md` 格式
3. **数据刷新问题**: Dashboard 需要重新扫描文件

---

## 立即解决方案

### 方案 1: 使用默认端口重启 Dashboard（最推荐）

```bash
# 1. 停止当前 Dashboard
# 在运行 Dashboard 的终端按 Ctrl+C

# 2. 使用默认端口 5000 重新启动
npx -y @pimzino/spec-workflow-mcp@latest --dashboard

# 3. 访问 http://localhost:5000/#/specs
```

**为什么**: 默认端口 5000 确保 MCP 服务器和 Dashboard 正确连接。

### 方案 2: 检查浏览器控制台

1. **打开开发者工具**
   - Chrome/Edge: F12 或 Cmd+Option+I (Mac)
   - Firefox: F12 或 Cmd+Option+I (Mac)

2. **查看 Console**
   - 是否有红色错误？
   - 是否有警告信息？

3. **查看 Network**
   - 刷新页面（F5）
   - 查看是否有失败的 API 请求
   - 查看请求的响应状态码

### 方案 3: 验证文件可访问性

```bash
# 检查文件是否存在且可读
ls -la .spec-workflow/specs/referee-app/

# 检查文件内容
head -20 .spec-workflow/specs/referee-app/tasks.md

# 检查实现日志
ls -la .spec-workflow/specs/referee-app/Implementation\ Logs/
```

---

## 详细排查步骤

### 步骤 1: 确认 Dashboard 状态

```bash
# 检查 Dashboard 进程
ps aux | grep "spec-workflow" | grep -v grep

# 检查端口占用
lsof -i :5001
lsof -i :5000
```

### 步骤 2: 检查 Dashboard 日志

查看运行 Dashboard 的终端输出，应该看到类似：
```
Dashboard running on http://localhost:5001
Scanning specs directory...
Found 1 specification: referee-app
```

如果有错误信息，请记录下来。

### 步骤 3: 测试 API 端点

在浏览器中直接访问以下 URL，查看是否有响应：

```
http://localhost:5001/api/specs
http://localhost:5001/api/specs/referee-app
http://localhost:5001/api/specs/referee-app/tasks
```

如果返回 JSON 数据，说明 API 正常。

### 步骤 4: 检查任务格式

当前任务格式：
```markdown
**状态：** `[x]`
```

Dashboard 可能需要识别：
- `- [x]` (列表格式)
- 或 `**状态：** [x]` (无反引号)

---

## 常见问题解决

### 问题 1: Dashboard 显示空白页面

**可能原因**:
- JavaScript 错误
- API 请求失败
- 文件无法读取

**解决**:
1. 检查浏览器控制台错误
2. 检查 Network 标签页的请求
3. 验证文件权限

### 问题 2: 任务进度显示为 0

**可能原因**:
- Dashboard 无法解析任务格式
- 文件路径不正确
- 数据未刷新

**解决**:
1. 重启 Dashboard
2. 刷新浏览器页面
3. 检查 `tasks.md` 格式

### 问题 3: 看不到规范列表

**可能原因**:
- Dashboard 无法扫描 `.spec-workflow/specs/` 目录
- 规范文件格式错误

**解决**:
```bash
# 检查规范目录结构
tree .spec-workflow/specs/

# 应该看到：
# referee-app/
#   ├── requirements.md
#   ├── design.md
#   ├── tasks.md
#   └── Implementation Logs/
```

---

## 快速修复命令

### 完全重启 Dashboard

```bash
# 1. 停止当前 Dashboard（Ctrl+C）

# 2. 清理可能的缓存（如果有）
# （通常不需要）

# 3. 使用默认端口重新启动
npx -y @pimzino/spec-workflow-mcp@latest --dashboard

# 4. 访问 http://localhost:5000/#/specs
```

### 验证 MCP 连接

在 Cursor 中，我可以帮您：
- 查看规范状态
- 查看任务列表
- 查看实现日志

如果 MCP 工具可以获取数据，说明数据本身没问题，问题可能在 Dashboard 的显示。

---

## 如果问题仍然存在

### 收集诊断信息

请提供以下信息：

1. **Dashboard 终端输出**
   ```bash
   # 截图或复制终端输出
   ```

2. **浏览器控制台错误**
   - 打开 F12 → Console
   - 截图或复制错误信息

3. **网络请求信息**
   - 打开 F12 → Network
   - 刷新页面
   - 查看失败的请求（红色）

4. **文件结构**
   ```bash
   tree .spec-workflow/specs/referee-app/
   ```

### 临时替代方案

即使 Dashboard 无法显示，您仍然可以：

1. **直接查看文件**
   - 任务: `.spec-workflow/specs/referee-app/tasks.md`
   - 日志: `.spec-workflow/specs/referee-app/Implementation Logs/`

2. **使用 MCP 工具**
   - 在 Cursor 中我可以帮您查看
   - 使用 `spec-status` 命令

3. **查看项目文档**
   - `docs/项目文件说明/` 目录

---

## 最可能的原因和解决方案

### 最可能的原因: 端口不匹配

**问题**: Dashboard 在 5001，但 MCP 服务器期望 5000

**解决方案**:
```bash
# 使用默认端口 5000 重启
npx -y @pimzino/spec-workflow-mcp@latest --dashboard
# 然后访问 http://localhost:5000/#/specs
```

### 第二可能的原因: 数据未刷新

**解决方案**:
1. 硬刷新浏览器页面（Cmd+Shift+R 或 Ctrl+Shift+R）
2. 等待几秒钟让 Dashboard 扫描文件
3. 检查 Dashboard 终端是否有扫描日志

---

## 验证清单

完成以下检查：

- [ ] Dashboard 使用默认端口 5000 运行
- [ ] 可以访问 http://localhost:5000/#/specs
- [ ] 浏览器控制台无错误
- [ ] 可以看到规范列表
- [ ] 可以看到任务进度（不是 0/0）
- [ ] 可以查看实现日志

---

**建议**: 首先尝试使用默认端口 5000 重启 Dashboard，这通常能解决 90% 的问题。

**最后更新**: 2025-01-21

