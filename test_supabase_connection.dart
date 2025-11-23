import 'package:supabase_flutter/supabase_flutter.dart';

/// 测试 Supabase 连接
/// 运行: dart run test_supabase_connection.dart
void main() async {
  print('==========================================');
  print('测试 Supabase 连接');
  print('==========================================');
  print('');

  // 从环境变量读取配置（模拟编译时参数）
  const supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://cjrmdxtfdlwhktnqueza.supabase.co',
  );

  const supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'sb_publishable_-4bjueJwjJ0DNONbsMG_Yw_UAkbDd19',
  );

  print('配置信息:');
  print('  URL: $supabaseUrl');
  print('  Key: ${supabaseAnonKey.substring(0, 20)}...');
  print('');

  try {
    print('正在初始化 Supabase...');
    
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
      debug: true,
    );

    print('✅ Supabase 初始化成功！');
    print('');

    // 测试连接
    print('正在测试连接...');
    final client = Supabase.instance.client;
    
    // 尝试获取当前用户（不需要登录）
    final response = await client.auth.getSession();
    
    print('✅ 连接测试成功！');
    print('');
    print('Supabase 配置正确，可以正常使用。');
    print('');

  } catch (e) {
    print('❌ 连接失败！');
    print('');
    print('错误信息: $e');
    print('');
    print('请检查:');
    print('  1. URL 是否正确');
    print('  2. Key 是否正确');
    print('  3. 网络连接是否正常');
    print('  4. Supabase 项目是否已创建');
    print('');
  }
}

