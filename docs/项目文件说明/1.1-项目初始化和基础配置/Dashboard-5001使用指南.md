# Dashboard 5001 端口使用指南

## 当前状态

- ✅ 端口 5000 被系统服务占用（ControlCenter）
- ✅ Dashboard 配置为使用端口 5001
- ✅ 已创建启动脚本

## 启动 Dashboard

### 方法 1: 使用启动脚本（推荐）

```bash
# 在项目根目录运行
./启动Dashboard-5001.sh
```

### 方法 2: 直接运行命令

```bash
npx -y @pimzino/spec-workflow-mcp@latest --dashboard --port 5001
```

## 访问 Dashboard

启动后，在浏览器中访问：

**http://localhost:5001/#/specs**

## 注意事项

### 1. 端口说明

- **5000**: 被系统服务占用（macOS ControlCenter）
- **5001**: Dashboard 使用此端口
- **5002**: 之前可能有其他进程使用（已停止）

### 2. MCP 服务器连接

MCP 服务器会自动连接到 Dashboard，无论 Dashboard 在哪个端口运行。

### 3. 如果看不到内容

1. **刷新浏览器页面**（F5 或 Cmd+R）
2. **硬刷新**（Cmd+Shift+R 或 Ctrl+Shift+R）
3. **检查浏览器控制台**（F12 → Console）
4. **等待几秒钟**让 Dashboard 扫描文件

### 4. 停止 Dashboard

在运行 Dashboard 的终端按 `Ctrl+C`

## 验证 Dashboard 是否正常运行

### 检查进程

```bash
# 查看 Dashboard 进程
ps aux | grep "spec-workflow" | grep dashboard

# 查看端口占用
lsof -i :5001
```

### 检查 API

在浏览器中访问以下 URL，应该返回 JSON 数据：

```
http://localhost:5001/api/specs
http://localhost:5001/api/specs/referee-app
```

## 故障排查

### 问题 1: 端口 5001 被占用

```bash
# 检查端口占用
lsof -i :5001

# 如果被占用，可以：
# 1. 停止占用端口的进程
# 2. 或使用其他端口（如 5003）
npx -y @pimzino/spec-workflow-mcp@latest --dashboard --port 5003
```

### 问题 2: Dashboard 启动失败

```bash
# 检查 Node.js 版本
node --version

# 检查网络连接
ping npmjs.com

# 清除 npx 缓存（如果需要）
rm -rf ~/.npm/_npx
```

### 问题 3: 浏览器无法访问

1. 确认 Dashboard 正在运行（检查终端输出）
2. 确认端口正确（5001）
3. 尝试使用 `127.0.0.1:5001` 而不是 `localhost:5001`
4. 检查防火墙设置

## 快速启动命令

```bash
# 一键启动（在项目根目录）
cd /Users/robert/开始学习编程/test-cursor
./启动Dashboard-5001.sh
```

## 相关文件

- 启动脚本: `启动Dashboard-5001.sh`
- MCP 配置: `mcp-config.json`
- 规范文件: `.spec-workflow/specs/referee-app/`

---

**最后更新**: 2025-01-21

