# Dashboard 显示问题 - 解决方案

## 问题确认

您的情况：
- ✅ Dashboard 已启动: http://localhost:5001/#/specs
- ❌ 看不到可视化内容

## 可能的原因分析

### 1. 端口不匹配问题 ⚠️

**问题**: Dashboard 运行在 5001，但 MCP 服务器可能连接到默认端口 5000

**检查**:
```bash
# 查看 Dashboard 实际运行的端口
# 检查是否有进程在 5000 或 5001 端口
lsof -i :5000
lsof -i :5001
```

**解决方案**:
```bash
# 方案 A: 使用默认端口 5000 启动（推荐）
# 先停止当前 Dashboard（Ctrl+C），然后：
npx -y @pimzino/spec-workflow-mcp@latest --dashboard

# 方案 B: 如果 5000 被占用，明确指定端口
npx -y @pimzino/spec-workflow-mcp@latest --dashboard --port 5001
```

### 2. 任务进度统计问题 ⚠️

**当前状态**:
- MCP 工具显示: `taskProgress: total: 0, completed: 0`
- 但实际任务 1.1 已完成（标记为 `[x]`）

**可能原因**:
- Dashboard 可能无法正确解析 `tasks.md` 中的任务状态
- 任务格式可能不符合 Dashboard 的解析要求

**检查任务格式**:
```markdown
# 当前格式（正确）
**状态：** `[x]`

# Dashboard 可能需要识别：
- [x] 已完成
- [-] 进行中  
- [ ] 待开始
```

### 3. Dashboard 数据刷新问题 ⚠️

Dashboard 可能需要：
1. **手动刷新页面**: 按 F5 或 Cmd+R
2. **重新扫描规范**: 等待几秒钟让 Dashboard 扫描文件
3. **清除浏览器缓存**: 清除缓存后重新加载

### 4. 浏览器兼容性问题 ⚠️

**检查**:
- 使用 Chrome 或 Firefox 浏览器
- 检查浏览器控制台是否有错误（F12）
- 检查网络请求是否成功

---

## 立即尝试的解决方案

### 方案 1: 重启 Dashboard（使用默认端口）

```bash
# 1. 停止当前 Dashboard（在运行 Dashboard 的终端按 Ctrl+C）

# 2. 使用默认端口 5000 重新启动
npx -y @pimzino/spec-workflow-mcp@latest --dashboard

# 3. 访问 http://localhost:5000/#/specs
```

### 方案 2: 检查浏览器控制台

1. **打开浏览器开发者工具**
   - Chrome/Edge: 按 F12 或 Cmd+Option+I (Mac)
   - Firefox: 按 F12 或 Cmd+Option+I (Mac)

2. **查看 Console 标签页**
   - 查看是否有红色错误信息
   - 查看是否有警告信息

3. **查看 Network 标签页**
   - 刷新页面（F5）
   - 查看是否有失败的请求（红色）
   - 查看请求的响应内容

### 方案 3: 验证规范文件

```bash
# 检查规范文件是否存在
ls -la .spec-workflow/specs/referee-app/

# 应该看到：
# - requirements.md ✅
# - design.md ✅
# - tasks.md ✅
# - Implementation Logs/ ✅
```

### 方案 4: 测试 MCP 连接

在 Cursor 中运行：
```
查看规范状态
```

或使用 MCP 工具：
- `spec-status` - 查看规范状态
- 如果能看到数据，说明 MCP 连接正常

---

## 详细排查步骤

### 步骤 1: 确认 Dashboard 正在运行

```bash
# 检查进程
ps aux | grep "spec-workflow"

# 检查端口
lsof -i :5001
```

### 步骤 2: 检查 Dashboard 日志

查看运行 Dashboard 的终端输出：
- 是否有错误信息？
- 是否显示"Dashboard running on port 5001"？
- 是否有文件扫描的日志？

### 步骤 3: 检查文件权限

```bash
# 检查文件权限
ls -la .spec-workflow/specs/referee-app/

# 确保文件可读
chmod -R 755 .spec-workflow/specs/
```

### 步骤 4: 测试直接访问

尝试访问：
- http://localhost:5001
- http://localhost:5001/#/specs
- http://localhost:5001/#/dashboard

查看哪个 URL 可以正常显示。

---

## 如果仍然无法显示

### 替代查看方式

即使 Dashboard 无法显示，您仍然可以：

1. **直接查看文件**
   ```bash
   # 查看任务列表
   cat .spec-workflow/specs/referee-app/tasks.md
   
   # 查看实现日志
   ls -la .spec-workflow/specs/referee-app/Implementation\ Logs/
   ```

2. **使用 MCP 工具**
   - 在 Cursor 中我可以帮您查看状态
   - 使用 `spec-status` 命令

3. **查看项目文档**
   - `docs/项目文件说明/` 目录中有详细说明

### 报告问题

如果问题持续，请收集以下信息：

1. **Dashboard 终端输出**（截图或复制）
2. **浏览器控制台错误**（F12 → Console）
3. **网络请求失败信息**（F12 → Network）
4. **文件结构**（运行 `tree .spec-workflow/`）

---

## 快速检查清单

- [ ] Dashboard 进程正在运行
- [ ] 可以访问 http://localhost:5001
- [ ] 浏览器控制台无错误
- [ ] 规范文件存在且可读
- [ ] MCP 工具可以获取数据
- [ ] 尝试使用默认端口 5000

---

**建议**: 先尝试使用默认端口 5000 重启 Dashboard，这通常能解决大部分问题。

**最后更新**: 2025-01-21

