# Dashboard 显示问题排查指南

## 问题描述

Dashboard 已启动（http://localhost:5001/#/specs），但看不到可视化内容。

## 可能的原因

### 1. 任务进度统计问题 ⚠️

**当前状态**:
```
taskProgress:
  total: 0
  completed: 0
  pending: 0
```

**问题**: Dashboard 可能没有正确解析 `tasks.md` 中的任务状态标记。

**检查方法**:
- 查看 `tasks.md` 文件中的状态标记格式
- 确认任务状态标记是否正确（`[x]`, `[-]`, `[ ]`）

### 2. 端口不匹配 ⚠️

**当前情况**:
- Dashboard 运行在: **5001**
- 默认端口: **5000**

**可能影响**:
- MCP 服务器可能连接到默认端口 5000
- Dashboard 在 5001，导致数据不同步

**解决方案**:
```bash
# 使用默认端口启动
npx -y @pimzino/spec-workflow-mcp@latest --dashboard

# 或指定端口（如果 5000 被占用）
npx -y @pimzino/spec-workflow-mcp@latest --dashboard --port 5001
```

### 3. 数据刷新问题 ⚠️

Dashboard 可能需要：
- 刷新页面（F5 或 Cmd+R）
- 重新扫描规范文件
- 等待数据同步

### 4. 规范文件格式问题 ⚠️

检查规范文件是否符合 Dashboard 的要求：
- `requirements.md` 存在 ✅
- `design.md` 存在 ✅
- `tasks.md` 存在 ✅
- 实现日志存在 ✅

---

## 排查步骤

### 步骤 1: 检查任务状态标记格式

```bash
# 查看任务状态标记
grep -n "状态" .spec-workflow/specs/referee-app/tasks.md | head -5
```

**正确格式应该是**:
```markdown
**状态：** `[x]`  # 已完成
**状态：** `[-]`  # 进行中
**状态：** `[ ]`  # 待开始
```

### 步骤 2: 检查 Dashboard 连接

1. **确认 Dashboard 正在运行**
   ```bash
   # 检查进程
   ps aux | grep spec-workflow
   ```

2. **访问 Dashboard**
   - 打开: http://localhost:5001/#/specs
   - 或: http://localhost:5001
   - 检查是否有错误信息

3. **检查浏览器控制台**
   - 打开浏览器开发者工具（F12）
   - 查看 Console 标签页
   - 查看是否有错误信息

### 步骤 3: 检查 MCP 服务器连接

1. **确认 MCP 配置正确**
   - 检查 `mcp-config.json`
   - 确认项目路径正确

2. **测试 MCP 连接**
   - 在 Cursor 中使用 MCP 工具
   - 运行 `spec-status` 命令
   - 查看是否能获取数据

### 步骤 4: 手动刷新数据

1. **重启 Dashboard**
   ```bash
   # 停止当前 Dashboard（Ctrl+C）
   # 重新启动
   npx -y @pimzino/spec-workflow-mcp@latest --dashboard
   ```

2. **清除浏览器缓存**
   - 清除浏览器缓存
   - 硬刷新页面（Cmd+Shift+R 或 Ctrl+Shift+R）

---

## 常见问题解决

### 问题 1: Dashboard 显示空白

**可能原因**:
- 规范文件格式不正确
- Dashboard 无法读取文件
- 权限问题

**解决方案**:
```bash
# 检查文件权限
ls -la .spec-workflow/specs/referee-app/

# 检查文件内容
head -20 .spec-workflow/specs/referee-app/tasks.md
```

### 问题 2: 任务进度显示为 0

**可能原因**:
- Dashboard 无法解析任务状态标记
- 任务格式不符合要求

**解决方案**:
- 检查 `tasks.md` 中的状态标记格式
- 确保使用正确的 Markdown 格式
- 尝试手动更新任务状态

### 问题 3: 看不到规范列表

**可能原因**:
- Dashboard 无法扫描 `.spec-workflow/specs/` 目录
- 规范文件不存在或格式错误

**解决方案**:
```bash
# 检查规范目录
ls -la .spec-workflow/specs/

# 检查是否有规范文件
ls -la .spec-workflow/specs/referee-app/
```

---

## 验证检查清单

### ✅ 基础检查

- [ ] Dashboard 正在运行
- [ ] 可以访问 http://localhost:5001
- [ ] 浏览器控制台无错误
- [ ] 规范文件存在

### ✅ 数据检查

- [ ] `requirements.md` 存在且格式正确
- [ ] `design.md` 存在且格式正确
- [ ] `tasks.md` 存在且格式正确
- [ ] 实现日志目录存在

### ✅ 连接检查

- [ ] MCP 服务器可以连接
- [ ] `spec-status` 命令可以执行
- [ ] 项目路径配置正确

---

## 快速修复尝试

### 方法 1: 重启 Dashboard

```bash
# 1. 停止当前 Dashboard（在运行 Dashboard 的终端按 Ctrl+C）

# 2. 使用默认端口重新启动
npx -y @pimzino/spec-workflow-mcp@latest --dashboard

# 3. 访问 http://localhost:5000
```

### 方法 2: 检查并修复任务格式

确保 `tasks.md` 中的任务状态标记格式正确：

```markdown
### 任务 1.1：项目初始化和基础配置

**状态：** `[x]`  ← 确保格式正确
```

### 方法 3: 手动触发数据刷新

1. 在 Dashboard 中点击"刷新"按钮（如果有）
2. 或重新加载页面
3. 或重启 Dashboard

---

## 如果仍然无法显示

### 替代方案

1. **直接查看文件**
   - 任务列表: `.spec-workflow/specs/referee-app/tasks.md`
   - 实现日志: `.spec-workflow/specs/referee-app/Implementation Logs/`

2. **使用 MCP 工具**
   - 在 Cursor 中使用 MCP 命令查看状态
   - 使用 `spec-status` 查看规范状态

3. **查看项目文档**
   - `docs/项目文件说明/` 目录中的文档

---

## 调试信息收集

如果问题持续，请收集以下信息：

1. **Dashboard 日志**
   - 查看运行 Dashboard 的终端输出
   - 查看是否有错误信息

2. **浏览器控制台**
   - 打开开发者工具（F12）
   - 查看 Console 和 Network 标签页
   - 截图错误信息

3. **文件结构**
   ```bash
   # 运行以下命令并保存输出
   tree .spec-workflow/specs/referee-app/
   ls -la .spec-workflow/specs/referee-app/
   ```

4. **MCP 状态**
   - 运行 `spec-status` 命令
   - 保存输出结果

---

**最后更新**: 2025-01-21  
**问题状态**: 待排查

