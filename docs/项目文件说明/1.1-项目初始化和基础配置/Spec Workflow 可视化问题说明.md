# Spec Workflow 可视化问题说明

## 问题描述

在 spec workflow 中看不到任何可视化表现。

## 原因分析

### 1. Dashboard 未启动

Spec Workflow MCP 提供了一个 Web 仪表板用于可视化，但需要手动启动。

### 2. 如何启动 Dashboard

根据 `MCP_SETUP.md` 文档，需要运行以下命令：

```bash
npx -y @pimzino/spec-workflow-mcp@latest --dashboard
```

然后访问：**http://localhost:5000**

### 3. Dashboard 功能

Dashboard 提供以下可视化功能：
- 📊 **规范状态总览**: 显示所有规范的当前状态
- 📋 **任务进度跟踪**: 可视化进度条和详细状态
- ✅ **审批状态**: 显示审批请求和状态
- 📝 **实现日志**: 可搜索的任务实现日志
- 🔄 **实时更新**: 规范和任务的实时更新

---

## 解决方案

### 方案 1: 启动 Web Dashboard（推荐）

1. **启动 Dashboard**:
   ```bash
   npx -y @pimzino/spec-workflow-mcp@latest --dashboard
   ```

2. **访问 Dashboard**:
   - 打开浏览器
   - 访问: http://localhost:5000
   - 您将看到规范、任务、审批等的可视化界面

3. **保持 Dashboard 运行**:
   - Dashboard 需要在后台运行
   - 可以在终端中保持运行，或使用后台进程

### 方案 2: 使用 VSCode 扩展

如果安装了 VSCode 扩展，可以在 VSCode 侧边栏中查看可视化界面。

### 方案 3: 使用 MCP 工具命令

即使没有 Dashboard，也可以通过 MCP 工具命令查看状态：

```bash
# 查看规范状态
mcp_spec-workflow_spec-status

# 查看任务列表
读取 .spec-workflow/specs/referee-app/tasks.md

# 查看实现日志
读取 .spec-workflow/specs/referee-app/Implementation Logs/
```

---

## 当前状态检查

### 规范状态

使用以下命令检查当前规范状态：

```bash
# 通过 MCP 工具
mcp_spec-workflow_spec-status --specName referee-app
```

### 任务状态

查看任务文件：
- 位置: `.spec-workflow/specs/referee-app/tasks.md`
- 状态标记:
  - `[ ]` - 待开始
  - `[-]` - 进行中
  - `[x]` - 已完成

### 实现日志

查看实现日志：
- 位置: `.spec-workflow/specs/referee-app/Implementation Logs/`
- 格式: `task-{任务ID}_{时间戳}.md`

---

## 为什么看不到可视化？

### 可能的原因

1. **Dashboard 未启动** ⚠️
   - Dashboard 需要手动启动
   - 不是自动启动的服务

2. **MCP 服务器未运行** ⚠️
   - 需要确保 MCP 服务器正在运行
   - 检查 Cursor 的 MCP 配置

3. **端口被占用** ⚠️
   - Dashboard 默认使用 5000 端口
   - 如果被占用，需要更改端口

4. **浏览器访问问题** ⚠️
   - 确保浏览器可以访问 localhost:5000
   - 检查防火墙设置

---

## 快速启动指南

### 步骤 1: 启动 Dashboard

```bash
# 在项目根目录运行
cd /Users/robert/开始学习编程/test-cursor
npx -y @pimzino/spec-workflow-mcp@latest --dashboard
```

### 步骤 2: 访问 Dashboard

1. 打开浏览器
2. 访问: http://localhost:5000
3. 您应该看到 Spec Workflow Dashboard

### 步骤 3: 查看可视化

在 Dashboard 中，您可以：
- 查看所有规范列表
- 查看任务进度
- 查看审批状态
- 查看实现日志
- 跟踪开发进度

---

## 替代方案

如果 Dashboard 无法使用，可以通过以下方式查看状态：

### 1. 直接查看文件

```bash
# 查看任务列表
cat .spec-workflow/specs/referee-app/tasks.md

# 查看实现日志
ls -la .spec-workflow/specs/referee-app/Implementation\ Logs/
```

### 2. 使用 MCP 工具

在 Cursor 中，我可以帮您：
- 查看规范状态
- 查看任务列表
- 查看实现日志
- 更新任务状态

### 3. 查看项目文档

- 任务列表: `.spec-workflow/specs/referee-app/tasks.md`
- 实现日志: `.spec-workflow/specs/referee-app/Implementation Logs/`
- 项目文件说明: `docs/项目文件说明/`

---

## 总结

**问题**: 看不到可视化表现  
**原因**: Dashboard 需要手动启动  
**解决**: 运行 `npx -y @pimzino/spec-workflow-mcp@latest --dashboard` 并访问 http://localhost:5000

**当前状态**:
- ✅ MCP 配置正确
- ✅ 规范文件存在
- ✅ 任务文件存在
- ✅ 实现日志存在
- ⚠️ Dashboard 需要手动启动

---

**最后更新**: 2025-01-21

