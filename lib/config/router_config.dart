import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// TODO: 导入页面组件（将在后续任务中创建）
// import 'screens/auth/login_screen.dart';
// import 'screens/auth/register_screen.dart';
// import 'screens/referee/referee_home_screen.dart';
// import 'screens/admin/admin_home_screen.dart';

/// 路由配置
/// 使用 GoRouter 管理应用路由和导航
final router = GoRouter(
  // 路由守卫：根据认证状态和用户角色进行路由重定向
  redirect: (BuildContext context, GoRouterState state) {
    final supabase = Supabase.instance.client;
    final isAuthenticated = supabase.auth.currentUser != null;
    final isLoginRoute = state.matchedLocation == '/login';
    final isRegisterRoute = state.matchedLocation == '/register';

    // 未登录用户只能访问登录和注册页面
    if (!isAuthenticated && !isLoginRoute && !isRegisterRoute) {
      return '/login';
    }

    // 已登录用户不能访问登录和注册页面
    if (isAuthenticated && (isLoginRoute || isRegisterRoute)) {
      // TODO: 根据用户角色跳转到不同主页
      // 暂时返回根路径，后续任务中会实现角色区分
      return '/';
    }

    return null; // 允许访问
  },
  routes: [
    // 认证相关路由
    GoRoute(
      path: '/login',
      builder: (context, state) {
        // TODO: 返回 LoginScreen（任务 1.5 中实现）
        return const Scaffold(
          body: Center(child: Text('登录页面（待实现）')),
        );
      },
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) {
        // TODO: 返回 RegisterScreen（任务 1.5 中实现）
        return const Scaffold(
          body: Center(child: Text('注册页面（待实现）')),
        );
      },
    ),
    // 根路径
    GoRoute(
      path: '/',
      builder: (context, state) {
        // TODO: 根据用户角色显示不同主页（任务 1.15 和 1.16 中实现）
        return const Scaffold(
          body: Center(child: Text('主页（待实现）')),
        );
      },
    ),
    // TODO: 添加裁判端和管理员端路由（后续任务中实现）
  ],
);

