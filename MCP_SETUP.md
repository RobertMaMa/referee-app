# Spec Workflow MCP 配置指南

## 配置说明

我已经为您创建了 MCP 服务器配置文件 `mcp-config.json`，其中包含了已更新为当前项目路径的配置。

## 如何配置 Cursor

1. **在 Cursor 中添加 MCP 配置：**
   - 打开 Cursor 设置（Settings）
   - 找到 MCP (Model Context Protocol) 服务器配置
   - 将 `mcp-config.json` 中的内容添加到您的 MCP 配置中
   - 或者直接将配置添加到 Cursor 的 MCP 设置文件中

2. **配置文件位置：**
   通常 Cursor 的 MCP 配置位于用户配置目录，您需要将配置添加到那里。

## 启动仪表板

在使用 MCP 之前，您需要启动 Web 仪表板：

```bash
cd "referee app demo"
./启动Dashboard.sh
```

然后访问：http://localhost:5000

## 使用示例

配置完成后，您可以使用自然语言命令与 Spec Workflow MCP 交互：

- "创建一个用户认证的规范" - 为功能生成完整的规范工作流
- "列出我的规范" - 显示所有规范及其当前状态
- "执行规范 referee-app 中的任务 1.2" - 运行规范中的特定任务

## 功能特性

- **结构化开发工作流**：通过需求、设计和任务阶段引导开发
- **实时 Web 仪表板**：提供规范和任务的实时更新
- **VSCode 扩展**：可在 VSCode 中集成侧边栏仪表板
- **审批工作流**：完整的审批流程，确保质量
- **任务进度跟踪**：可视化进度条和详细状态更新
- **实现日志**：可搜索的任务实现日志

## 项目路径

当前项目路径已配置为：`/Users/robert/开始学习编程/test-cursor/referee app demo`

如果需要更改，请修改配置中的 `args` 参数中的路径。

