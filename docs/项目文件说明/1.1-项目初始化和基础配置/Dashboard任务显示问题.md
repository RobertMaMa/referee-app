# Dashboard 任务显示问题 - 解决方案

## 问题描述

在 Dashboard 中看不到任务进度，显示"暂无任务数据"。

## 问题分析

### 当前情况

1. **Dashboard 显示的是 "Data Crawler" 规范**
   - 从图片可以看到，规范选择器显示的是 "Data Crawler"
   - 需要切换到 "referee-app" 规范

2. **任务进度统计为 0**
   - MCP 工具显示: `taskProgress: total: 0, completed: 0`
   - 但实际有 27 个任务，1 个已完成

3. **可能的原因**
   - Dashboard 无法正确解析 `tasks.md` 中的任务格式
   - 任务格式可能不符合 Dashboard 的解析要求

## 解决方案

### 方案 1: 切换到正确的规范（最重要）

**步骤**:
1. 在 Dashboard 顶部找到"规范:"下拉菜单
2. 当前显示的是 "Data Crawler"
3. **点击下拉菜单，选择 "referee-app"**
4. 切换到 "referee-app" 后，应该能看到任务列表

### 方案 2: 检查任务格式

当前任务格式：
```markdown
### 任务 1.1：项目初始化和基础配置

**状态：** `[x]`
```

Dashboard 可能需要识别：
- 任务标题格式
- 状态标记格式
- 任务列表结构

### 方案 3: 刷新 Dashboard

1. **硬刷新浏览器**
   - Mac: Cmd+Shift+R
   - Windows/Linux: Ctrl+Shift+R

2. **等待扫描**
   - Dashboard 需要几秒钟扫描文件
   - 等待 5-10 秒后查看

3. **重启 Dashboard**
   ```bash
   # 停止当前 Dashboard（Ctrl+C）
   # 重新启动
   ./启动Dashboard.sh
   ```

## 验证步骤

### 1. 确认规范切换

在 Dashboard 中：
- ✅ 顶部"规范:"下拉菜单
- ✅ 选择 "referee-app"
- ✅ 查看任务列表是否显示

### 2. 检查任务数据

```bash
# 检查任务文件
cat .spec-workflow/specs/referee-app/tasks.md | head -30

# 检查任务数量
grep -c "### 任务" .spec-workflow/specs/referee-app/tasks.md
# 应该显示: 27

# 检查已完成任务
grep -c "\[x\]" .spec-workflow/specs/referee-app/tasks.md
# 应该显示: 1
```

### 3. 检查文件结构

```bash
ls -la .spec-workflow/specs/referee-app/
# 应该看到:
# - requirements.md ✅
# - design.md ✅
# - tasks.md ✅
# - Implementation Logs/ ✅
```

## 当前项目状态

### referee-app 规范
- **任务总数**: 27 个
- **已完成**: 1 个（任务 1.1）
- **待开始**: 26 个
- **文件位置**: `.spec-workflow/specs/referee-app/`

### data-crawler 规范
- 这是另一个规范
- 可能没有任务数据，所以显示"暂无任务数据"

## 操作指南

### 在 Dashboard 中查看 referee-app 任务

1. **打开 Dashboard**
   - 访问: http://localhost:5000/#/specs

2. **切换到 referee-app 规范**
   - 点击顶部"规范:"下拉菜单
   - 选择 "referee-app"

3. **查看任务列表**
   - 点击左侧"任务"菜单项
   - 应该看到 27 个任务
   - 任务 1.1 应该显示为已完成

4. **查看任务详情**
   - 点击任务查看详情
   - 查看实现日志

## 如果仍然看不到任务

### 检查清单

- [ ] 已切换到 "referee-app" 规范（不是 "Data Crawler"）
- [ ] 已点击左侧"任务"菜单项
- [ ] 已等待几秒钟让 Dashboard 扫描文件
- [ ] 已硬刷新浏览器页面
- [ ] 浏览器控制台无错误（F12 → Console）

### 进一步排查

1. **检查 Dashboard 日志**
   ```bash
   # 查看 Dashboard 终端输出
   # 查看是否有文件扫描的日志
   ```

2. **检查文件权限**
   ```bash
   ls -la .spec-workflow/specs/referee-app/tasks.md
   # 确保文件可读
   ```

3. **测试 MCP 连接**
   - 在 Cursor 中使用 MCP 工具
   - 运行 `spec-status` 命令
   - 查看是否能获取数据

## 总结

**主要问题**: Dashboard 显示的是 "Data Crawler" 规范，需要切换到 "referee-app" 规范。

**解决步骤**:
1. ✅ 在 Dashboard 顶部选择 "referee-app" 规范
2. ✅ 点击左侧"任务"菜单
3. ✅ 应该能看到 27 个任务

---

**最后更新**: 2025-01-21

