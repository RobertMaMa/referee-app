# Spec Workflow Dashboard - 快速指南

## ✅ 迁移完成

**Dashboard 已成功迁移到端口 5000 并启动！**

## 🚀 立即访问

**http://localhost:5000/#/specs**

## 📊 当前状态

### Dashboard 信息
- ✅ **状态**: 运行中
- ✅ **端口**: 5000 (默认端口)
- ✅ **项目**: test-cursor (referee-app)

### 项目信息
- **规范名称**: referee-app
- **状态**: ready-for-implementation
- **当前阶段**: implementation

### 任务进度
- **总任务**: 27 个
- **已完成**: 1 个 ✅
  - 任务 1.1: 项目初始化和基础配置
- **待开始**: 26 个

## 🎯 在 Dashboard 中查看

1. **打开浏览器**
   - 访问: http://localhost:5000/#/specs

2. **查看规范列表**
   - 应该看到 "referee-app" 规范

3. **查看任务进度**
   - 点击规范查看任务列表
   - 查看任务状态和进度

4. **查看实现日志**
   - 查看任务 1.1 的实现记录

## 🔧 管理 Dashboard

### 启动 Dashboard
```bash
./启动Dashboard.sh
```

### 停止 Dashboard
在运行 Dashboard 的终端按 `Ctrl+C`

### 检查状态
```bash
# 检查进程
ps aux | grep "spec-workflow.*dashboard" | grep -v grep

# 检查端口
lsof -i :5000
```

## 📝 相关文档

- **使用指南**: `docs/项目文件说明/Dashboard使用指南.md`
- **迁移说明**: `docs/项目文件说明/迁移完成说明.md`

## ⚠️ 注意事项

1. **首次访问可能需要等待几秒**
   - Dashboard 需要扫描文件
   - 等待 5-10 秒后刷新页面

2. **如果看不到内容**
   - 硬刷新浏览器（Cmd+Shift+R）
   - 检查浏览器控制台（F12）
   - 确认 Dashboard 正在运行

3. **MCP 服务器连接**
   - MCP 服务器会自动连接到 Dashboard
   - 项目会自动出现在 Dashboard 中

---

**最后更新**: 2025-01-21  
**状态**: ✅ Dashboard 运行中（端口 5000）

