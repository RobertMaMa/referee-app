#!/bin/bash

# 启动 Spec Workflow Dashboard 在默认端口 5000
# 这是推荐配置，确保 MCP 服务器和 Dashboard 正确连接

echo "=========================================="
echo "正在启动 Spec Workflow Dashboard"
echo "端口: 5000 (默认端口)"
echo "=========================================="
echo ""
echo "访问地址: http://localhost:5000/#/specs"
echo ""
echo "按 Ctrl+C 停止 Dashboard"
echo "=========================================="
echo ""

# 启动 Dashboard（使用默认端口 5000）
npx -y @pimzino/spec-workflow-mcp@latest --dashboard

