#!/bin/bash

# Supabase 配置验证脚本

echo "=========================================="
echo "验证 Supabase 配置"
echo "=========================================="
echo ""

# 从 start.sh 读取配置（直接读取默认值）
SUPABASE_URL="https://cjrmdxtfdlwhktnqueza.supabase.co"
SUPABASE_ANON_KEY="sb_publishable_-4bjueJwjJ0DNONbsMG_Yw_UAkbDd19"

echo "配置信息:"
echo "  URL: $SUPABASE_URL"
echo "  Key: ${SUPABASE_ANON_KEY:0:30}..."
echo ""

# 验证 URL 格式
if [[ ! "$SUPABASE_URL" =~ ^https://.*\.supabase\.co$ ]]; then
    echo "❌ URL 格式不正确"
    echo "   应该是: https://xxxxx.supabase.co"
    exit 1
else
    echo "✅ URL 格式正确"
fi

# 验证 Key 格式
if [[ -z "$SUPABASE_ANON_KEY" ]] || [[ "$SUPABASE_ANON_KEY" == "your-anon-key-here" ]]; then
    echo "❌ Key 未配置或使用默认值"
    exit 1
else
    echo "✅ Key 已配置"
fi

# 验证 Key 长度（Supabase key 通常比较长）
if [[ ${#SUPABASE_ANON_KEY} -lt 20 ]]; then
    echo "⚠️  Key 长度似乎太短，请确认是否正确"
else
    echo "✅ Key 长度正常"
fi

# 测试网络连接
echo ""
echo "正在测试网络连接..."
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" -H "apikey: $SUPABASE_ANON_KEY" "$SUPABASE_URL/rest/v1/" 2>/dev/null)

if [ "$HTTP_CODE" == "401" ] || [ "$HTTP_CODE" == "200" ]; then
    echo "✅ 网络连接正常 (HTTP $HTTP_CODE)"
    echo "   (401 或 200 都表示 Supabase 服务正常)"
elif [ "$HTTP_CODE" == "000" ]; then
    echo "⚠️  无法连接到 Supabase (可能是网络问题)"
    echo "   请检查网络连接或 Supabase 项目状态"
else
    echo "⚠️  连接返回: HTTP $HTTP_CODE"
    echo "   如果返回 404，可能是项目未创建或 URL 错误"
fi

# 测试 Flutter 配置
echo ""
echo "正在验证 Flutter 配置..."
if flutter pub get > /dev/null 2>&1; then
    echo "✅ Flutter 依赖正常"
else
    echo "❌ Flutter 依赖有问题"
    exit 1
fi

# 验证代码配置
echo ""
echo "正在验证代码配置..."
if grep -q "cjrmdxtfdlwhktnqueza" start.sh 2>/dev/null; then
    echo "✅ start.sh 脚本配置正确"
else
    echo "⚠️  start.sh 脚本中可能未配置 URL"
fi

echo ""
echo "=========================================="
echo "验证完成"
echo "=========================================="
echo ""

# 总结
if [ "$HTTP_CODE" == "401" ] || [ "$HTTP_CODE" == "200" ]; then
    echo "✅ 配置验证通过！"
    echo ""
    echo "下一步: 运行 ./start.sh 启动应用"
else
    echo "⚠️  配置可能有问题，请检查:"
    echo "  1. Supabase 项目是否已创建"
    echo "  2. URL 和 Key 是否正确"
    echo "  3. 网络连接是否正常"
fi

echo ""
