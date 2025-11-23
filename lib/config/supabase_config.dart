import 'package:supabase_flutter/supabase_flutter.dart';
import 'app_config.dart';

/// Supabase 配置类
/// 负责初始化和管理 Supabase 客户端连接
class SupabaseConfig {
  /// 初始化 Supabase
  /// 从环境变量或配置文件读取 URL 和 Key
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      anonKey: AppConfig.supabaseAnonKey,
      debug: false, // 生产环境设为 false
    );
  }

  /// 获取 Supabase 客户端实例
  static SupabaseClient get client => Supabase.instance.client;

  /// 获取认证客户端
  static GoTrueClient get auth => client.auth;
}

