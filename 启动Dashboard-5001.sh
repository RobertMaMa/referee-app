#!/bin/bash

# 启动 Spec Workflow Dashboard 在端口 5001
# 备用方案: 如果端口 5000 被占用，使用此脚本

echo "=========================================="
echo "正在启动 Spec Workflow Dashboard"
echo "端口: 5001 (备用端口)"
echo "=========================================="
echo ""
echo "访问地址: http://localhost:5001/#/specs"
echo ""
echo "注意: 推荐使用默认端口 5000 (启动Dashboard.sh)"
echo "按 Ctrl+C 停止 Dashboard"
echo "=========================================="
echo ""

# 启动 Dashboard（使用端口 5001）
npx -y @pimzino/spec-workflow-mcp@latest --dashboard --port 5001

