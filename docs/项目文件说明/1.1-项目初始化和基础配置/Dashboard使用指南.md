# Spec Workflow Dashboard 使用指南

## 当前配置

✅ **端口 5000 已释放，已迁移到默认端口 5000**

- **推荐端口**: 5000 (默认端口)
- **备用端口**: 5001 (如果 5000 被占用)
- **项目**: referee-app

## 快速启动

### 方法 1: 使用启动脚本（推荐）

```bash
# 在项目根目录运行
./启动Dashboard.sh
```

### 方法 2: 直接运行命令

```bash
npx -y @pimzino/spec-workflow-mcp@latest --dashboard
```

## 访问 Dashboard

启动后，在浏览器中访问：

**http://localhost:5000/#/specs**

## Dashboard 功能

### 1. 规范总览
- 查看所有规范列表
- 查看规范状态和进度
- 查看各阶段完成情况

### 2. 任务管理
- 查看任务列表
- 查看任务状态（待开始/进行中/已完成）
- 查看任务进度统计

### 3. 实现日志
- 查看任务实现记录
- 搜索实现日志
- 查看实现详情

### 4. 审批管理
- 查看审批请求
- 查看审批状态
- 管理审批流程

## 当前项目状态

### 规范信息
- **名称**: referee-app
- **状态**: ready-for-implementation
- **当前阶段**: implementation

### 任务进度
- **总任务数**: 27 个
- **已完成**: 1 个（任务 1.1）
- **进行中**: 0 个
- **待开始**: 26 个

### 文件结构
```
.spec-workflow/specs/referee-app/
├── requirements.md          # 需求文档
├── design.md                # 设计文档
├── tasks.md                 # 任务列表
└── Implementation Logs/     # 实现日志
    └── task-1.1_*.md        # 任务 1.1 实现日志
```

## 故障排查

### 问题 1: 端口 5000 被占用

**检查端口占用**:
```bash
lsof -i :5000
```

**解决方案**:
1. 停止占用端口的进程
2. 或使用备用端口 5001: `./启动Dashboard-5001.sh`

### 问题 2: Dashboard 无法访问

**检查步骤**:
1. 确认 Dashboard 正在运行（查看终端输出）
2. 确认端口正确（5000）
3. 尝试硬刷新浏览器（Cmd+Shift+R）
4. 检查浏览器控制台（F12 → Console）

### 问题 3: 看不到可视化内容

**可能原因**:
- Dashboard 正在扫描文件（等待几秒）
- 浏览器缓存问题（清除缓存）
- 文件权限问题

**解决方案**:
1. 等待 5-10 秒让 Dashboard 扫描文件
2. 硬刷新浏览器页面
3. 检查文件权限: `ls -la .spec-workflow/specs/referee-app/`

## 停止 Dashboard

在运行 Dashboard 的终端按 `Ctrl+C`

## 验证 Dashboard 运行状态

### 检查进程
```bash
ps aux | grep "spec-workflow" | grep dashboard
```

### 检查端口
```bash
lsof -i :5000
```

### 测试 API
在浏览器中访问：
```
http://localhost:5000/api/specs
http://localhost:5000/api/specs/referee-app
```

应该返回 JSON 数据。

## 相关文件

- **启动脚本**: `启动Dashboard.sh` (端口 5000)
- **备用脚本**: `启动Dashboard-5001.sh` (端口 5001)
- **MCP 配置**: `mcp-config.json`
- **规范文件**: `.spec-workflow/specs/referee-app/`

## 使用技巧

### 1. 实时更新
Dashboard 会自动扫描文件变化，但可能需要几秒钟刷新。

### 2. 搜索功能
在 Dashboard 中可以使用搜索功能查找：
- 规范名称
- 任务内容
- 实现日志

### 3. 筛选功能
可以按状态筛选：
- 所有任务
- 待开始
- 进行中
- 已完成

## 下一步

1. **启动 Dashboard**: `./启动Dashboard.sh`
2. **访问**: http://localhost:5000/#/specs
3. **查看项目**: 选择 "referee-app" 规范
4. **查看任务**: 查看任务列表和进度

---

**最后更新**: 2025-01-21  
**状态**: ✅ 已迁移到端口 5000

