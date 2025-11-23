/// 应用配置类
/// 管理环境变量和应用级别的配置
class AppConfig {
  /// Supabase 项目 URL
  /// 从环境变量读取，如果未设置则使用默认值（开发环境）
  /// 生产环境必须通过环境变量设置
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://your-project.supabase.co',
  );

  /// Supabase 匿名 Key
  /// 从环境变量读取，生产环境必须设置
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'your-anon-key-here',
  );

  /// 应用名称
  static const String appName = '裁判应用';

  /// 应用版本
  static const String appVersion = '1.0.0';
}

