# Referee App - 设计文档

## 1. 设计概述

### 1.1 设计目标
基于需求文档，本设计文档详细描述 Referee App 的技术架构、数据库设计、前端架构、API 集成、UI/UX 设计、安全设计和部署方案。

### 1.2 设计原则
- **MVP 优先**：优先实现核心功能，高级特性延后
- **可扩展性**：为后期功能扩展预留接口和结构弹性
- **安全性**：在数据库层面做好权限控制，避免前端绕过
- **性能优化**：确保核心功能流畅运行
- **代码质量**：保持良好代码结构、模块化、注释完整

### 1.3 技术栈
- **前端框架**：Flutter (Dart)
- **后端服务**：Supabase (PostgreSQL + Auth + Storage)
- **部署**：GitHub + Vercel + App Store TestFlight

## 2. 系统架构设计

### 2.1 整体架构

```
┌─────────────────────────────────────────────────────────┐
│                    Flutter App (客户端)                   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │ 裁判端 UI    │  │ 管理员端 UI  │  │ 共享组件库   │  │
│  └──────────────┘  └──────────────┘  └──────────────┘  │
│           │               │               │             │
│  ┌──────────────────────────────────────────────────┐  │
│  │           状态管理 (Provider/Riverpod)            │  │
│  └──────────────────────────────────────────────────┘  │
│           │               │               │             │
│  ┌──────────────────────────────────────────────────┐  │
│  │         服务层 (Repository Pattern)              │  │
│  │  - AuthService  - MatchService  - RefereeService │  │
│  └──────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
                        │
                        │ HTTPS / WebSocket
                        │
┌─────────────────────────────────────────────────────────┐
│              Supabase (后端即服务)                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │ Supabase Auth│  │ PostgreSQL DB│  │   Storage    │  │
│  │ (认证)       │  │ (数据库)     │  │ (文件存储)   │  │
│  └──────────────┘  └──────────────┘  └──────────────┘  │
│           │               │               │             │
│  ┌──────────────────────────────────────────────────┐  │
│  │         Row Level Security (RLS)                │  │
│  │         (数据权限控制)                           │  │
│  └──────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
```

### 2.2 架构层次说明

#### 2.2.1 表示层 (Presentation Layer)
- **职责**：UI 展示和用户交互
- **技术**：Flutter Widgets, Material Design 3
- **特点**：
  - 响应式设计，适配 iPhone 16 尺寸标准
  - 支持暗色模式和字体大小调节
  - 表单输入校验和错误提示

#### 2.2.2 业务逻辑层 (Business Logic Layer)
- **职责**：业务逻辑处理和状态管理
- **技术**：Provider/Riverpod 状态管理
- **特点**：
  - 分离裁判端和管理员端的业务逻辑
  - 统一的数据状态管理
  - 支持应用内通知机制

#### 2.2.3 数据访问层 (Data Access Layer)
- **职责**：与 Supabase 交互，数据 CRUD 操作
- **技术**：Supabase Flutter SDK
- **特点**：
  - Repository 模式封装数据访问
  - 错误处理和重试机制
  - 数据缓存策略（本地存储）

#### 2.2.4 数据持久层 (Data Persistence Layer)
- **职责**：数据存储和权限控制
- **技术**：Supabase (PostgreSQL + RLS)
- **特点**：
  - 数据库层面的权限控制（RLS）
  - 事务支持确保数据一致性
  - 自动备份和版本控制

## 3. 数据库设计

### 3.1 数据库选型
- **数据库**：PostgreSQL (Supabase 托管)
- **特点**：
  - 关系型数据库，支持复杂查询
  - 行级安全（RLS）实现细粒度权限控制
  - 支持 JSON 字段存储灵活数据
  - 自动备份和恢复

### 3.2 数据表设计

#### 3.2.1 users (用户表 - Supabase Auth 扩展)
**说明**：扩展 Supabase Auth 的用户信息，存储角色和额外信息

```sql
CREATE TABLE public.users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT UNIQUE NOT NULL,
  user_role TEXT NOT NULL CHECK (user_role IN ('admin', 'referee')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 启用 RLS
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

-- RLS 策略：用户可以查看和更新自己的信息，管理员可以查看所有用户
CREATE POLICY "Users can view own data"
  ON public.users FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can update own data"
  ON public.users FOR UPDATE
  USING (auth.uid() = id);

CREATE POLICY "Admins can view all users"
  ON public.users FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE id = auth.uid() AND user_role = 'admin'
    )
  );
```

#### 3.2.2 referees (裁判资料表)
**说明**：存储裁判的详细资料信息

```sql
CREATE TABLE public.referees (
  id UUID PRIMARY KEY REFERENCES public.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  phone TEXT,
  level TEXT, -- 执法等级（如：国家级、一级、二级等）
  preferred_district TEXT[], -- 偏好区域（上海市各个区）数组
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 启用 RLS
ALTER TABLE public.referees ENABLE ROW LEVEL SECURITY;

-- RLS 策略：裁判可以查看和更新自己的资料，管理员可以查看所有裁判
CREATE POLICY "Referees can view own profile"
  ON public.referees FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Referees can update own profile"
  ON public.referees FOR UPDATE
  USING (auth.uid() = id);

CREATE POLICY "Admins can view all referees"
  ON public.referees FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE id = auth.uid() AND user_role = 'admin'
    )
  );
```

#### 3.2.3 availability_periods (可用时间段表)
**说明**：存储裁判申报的可用时间段

```sql
CREATE TABLE public.availability_periods (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  referee_id UUID NOT NULL REFERENCES public.referees(id) ON DELETE CASCADE,
  start_time TIMESTAMP WITH TIME ZONE NOT NULL,
  end_time TIMESTAMP WITH TIME ZONE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  CONSTRAINT valid_time_range CHECK (end_time > start_time)
);

-- 创建索引提高查询性能
CREATE INDEX idx_availability_referee_id ON public.availability_periods(referee_id);
CREATE INDEX idx_availability_time_range ON public.availability_periods(start_time, end_time);

-- 启用 RLS
ALTER TABLE public.availability_periods ENABLE ROW LEVEL SECURITY;

-- RLS 策略：裁判可以管理自己的可用时间，管理员可以查看所有可用时间
CREATE POLICY "Referees can manage own availability"
  ON public.availability_periods
  FOR ALL
  USING (auth.uid() = referee_id);

CREATE POLICY "Admins can view all availability"
  ON public.availability_periods
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE id = auth.uid() AND user_role = 'admin'
    )
  );
```

#### 3.2.4 matches (比赛表)
**说明**：存储比赛信息

```sql
CREATE TABLE public.matches (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  match_time TIMESTAMP WITH TIME ZONE NOT NULL,
  location TEXT NOT NULL,
  team_a TEXT NOT NULL, -- 参赛队伍 A
  team_b TEXT NOT NULL, -- 参赛队伍 B
  match_type TEXT, -- 比赛类型（如：友谊赛、联赛等）
  required_referees INTEGER DEFAULT 1, -- 所需裁判人数
  created_by UUID NOT NULL REFERENCES public.users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_matches_time ON public.matches(match_time);
CREATE INDEX idx_matches_created_by ON public.matches(created_by);

-- 启用 RLS
ALTER TABLE public.matches ENABLE ROW LEVEL SECURITY;

-- RLS 策略：管理员可以管理所有比赛，裁判可以查看自己被指派的比赛
CREATE POLICY "Admins can manage all matches"
  ON public.matches
  FOR ALL
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE id = auth.uid() AND user_role = 'admin'
    )
  );

CREATE POLICY "Referees can view assigned matches"
  ON public.matches
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.match_assignments
      WHERE match_id = matches.id
      AND referee_id = auth.uid()
    )
  );
```

#### 3.2.5 match_assignments (比赛指派表)
**说明**：存储比赛和裁判的指派关系

```sql
CREATE TABLE public.match_assignments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  match_id UUID NOT NULL REFERENCES public.matches(id) ON DELETE CASCADE,
  referee_id UUID NOT NULL REFERENCES public.referees(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'rejected')),
  assigned_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  responded_at TIMESTAMP WITH TIME ZONE,
  created_by UUID NOT NULL REFERENCES public.users(id), -- 指派的管理员
  UNIQUE(match_id, referee_id) -- 防止重复指派
);

-- 创建索引
CREATE INDEX idx_assignments_match_id ON public.match_assignments(match_id);
CREATE INDEX idx_assignments_referee_id ON public.match_assignments(referee_id);
CREATE INDEX idx_assignments_status ON public.match_assignments(status);

-- 启用 RLS
ALTER TABLE public.match_assignments ENABLE ROW LEVEL SECURITY;

-- RLS 策略：管理员可以管理所有指派，裁判可以查看和更新自己被指派的信息
CREATE POLICY "Admins can manage all assignments"
  ON public.match_assignments
  FOR ALL
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE id = auth.uid() AND user_role = 'admin'
    )
  );

CREATE POLICY "Referees can view own assignments"
  ON public.match_assignments
  FOR SELECT
  USING (auth.uid() = referee_id);

CREATE POLICY "Referees can update own assignment status"
  ON public.match_assignments
  FOR UPDATE
  USING (auth.uid() = referee_id)
  WITH CHECK (auth.uid() = referee_id);
```

#### 3.2.6 notifications (通知表) - MVP 阶段
**说明**：存储应用内通知信息

```sql
CREATE TABLE public.notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  type TEXT NOT NULL, -- 'assignment', 'confirmation', 'reminder' 等
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  related_match_id UUID REFERENCES public.matches(id) ON DELETE SET NULL,
  related_assignment_id UUID REFERENCES public.match_assignments(id) ON DELETE SET NULL,
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_notifications_user_id ON public.notifications(user_id);
CREATE INDEX idx_notifications_is_read ON public.notifications(is_read, created_at);

-- 启用 RLS
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

-- RLS 策略：用户只能查看自己的通知
CREATE POLICY "Users can view own notifications"
  ON public.notifications
  FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can update own notifications"
  ON public.notifications
  FOR UPDATE
  USING (auth.uid() = user_id);
```

#### 3.2.7 audit_logs (操作日志表) - 迭代 3
**说明**：记录用户登录和敏感操作日志

```sql
CREATE TABLE public.audit_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  action_type TEXT NOT NULL, -- 'login', 'create_match', 'assign_referee', 'confirm_assignment' 等
  resource_type TEXT, -- 'match', 'assignment', 'referee' 等
  resource_id UUID,
  details JSONB, -- 详细信息（JSON 格式）
  ip_address TEXT,
  user_agent TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_audit_logs_user_id ON public.audit_logs(user_id);
CREATE INDEX idx_audit_logs_action_type ON public.audit_logs(action_type);
CREATE INDEX idx_audit_logs_created_at ON public.audit_logs(created_at DESC);

-- 启用 RLS（仅管理员可查看）
ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Admins can view audit logs"
  ON public.audit_logs
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE id = auth.uid() AND user_role = 'admin'
    )
  );
```

### 3.3 数据库关系图

```
users (用户)
  ├── referees (1:1) - 裁判资料
  │   └── availability_periods (1:N) - 可用时间段
  │   └── match_assignments (1:N) - 比赛指派
  └── matches (1:N, created_by) - 创建的比赛
      └── match_assignments (1:N) - 比赛指派
          └── notifications (1:N) - 通知
  └── notifications (1:N) - 通知
  └── audit_logs (1:N) - 操作日志
```

### 3.4 数据库函数和触发器

#### 3.4.1 自动更新时间戳
```sql
-- 创建更新时间戳函数
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 为需要的表添加触发器
CREATE TRIGGER update_referees_updated_at
  BEFORE UPDATE ON public.referees
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_matches_updated_at
  BEFORE UPDATE ON public.matches
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

#### 3.4.2 创建通知触发器
```sql
-- 当有新的指派时，自动创建通知
CREATE OR REPLACE FUNCTION create_assignment_notification()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.notifications (user_id, type, title, message, related_match_id, related_assignment_id)
  VALUES (
    NEW.referee_id,
    'assignment',
    '新的比赛指派',
    '您被指派到一场比赛，请及时确认。',
    NEW.match_id,
    NEW.id
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER on_match_assignment_created
  AFTER INSERT ON public.match_assignments
  FOR EACH ROW
  EXECUTE FUNCTION create_assignment_notification();
```

## 4. 前端架构设计

### 4.1 Flutter 项目结构

```
lib/
├── main.dart                    # 应用入口
├── app.dart                     # 应用根组件
├── config/                      # 配置文件
│   ├── supabase_config.dart     # Supabase 配置
│   └── app_config.dart          # 应用配置
├── models/                      # 数据模型
│   ├── user.dart
│   ├── referee.dart
│   ├── match.dart
│   ├── availability_period.dart
│   ├── match_assignment.dart
│   └── notification.dart
├── services/                    # 服务层（Repository Pattern）
│   ├── auth_service.dart        # 认证服务
│   ├── referee_service.dart     # 裁判服务
│   ├── match_service.dart       # 比赛服务
│   ├── assignment_service.dart  # 指派服务
│   └── notification_service.dart # 通知服务
├── providers/                   # 状态管理（Provider/Riverpod）
│   ├── auth_provider.dart
│   ├── referee_provider.dart
│   ├── match_provider.dart
│   └── notification_provider.dart
├── screens/                     # 页面
│   ├── auth/                    # 认证相关页面
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── referee/                 # 裁判端页面
│   │   ├── referee_home_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── availability_screen.dart
│   │   ├── assignments_screen.dart
│   │   └── assignment_detail_screen.dart
│   └── admin/                   # 管理员端页面
│       ├── admin_home_screen.dart
│       ├── match_list_screen.dart
│       ├── match_create_screen.dart
│       ├── match_edit_screen.dart
│       ├── referee_list_screen.dart
│       ├── assignment_screen.dart
│       └── statistics_screen.dart
├── widgets/                     # 共享组件
│   ├── common/                  # 通用组件
│   │   ├── loading_indicator.dart
│   │   ├── error_message.dart
│   │   └── empty_state.dart
│   ├── referee/                 # 裁判端组件
│   │   ├── availability_item.dart
│   │   └── assignment_card.dart
│   └── admin/                   # 管理员端组件
│       ├── match_card.dart
│       ├── referee_card.dart
│       └── status_badge.dart
├── utils/                       # 工具类
│   ├── validators.dart          # 表单验证
│   ├── formatters.dart          # 数据格式化
│   ├── constants.dart           # 常量定义
│   └── helpers.dart             # 辅助函数
└── theme/                       # 主题配置
    ├── app_theme.dart
    ├── colors.dart
    └── typography.dart
```

### 4.2 状态管理方案

**选择 Provider (更简单，适合 MVP)**

- **优势**：
  - Flutter 官方推荐，文档完善
  - 学习曲线平缓
  - 足够满足 MVP 阶段需求
  - 代码简洁

**状态管理模式：**
```
Provider (ChangeNotifier)
  ├── AuthProvider - 认证状态
  ├── RefereeProvider - 裁判数据和操作
  ├── MatchProvider - 比赛数据和操作
  └── NotificationProvider - 通知状态
```

### 4.3 路由管理

**使用 GoRouter**

- **优势**：
  - 声明式路由，代码清晰
  - 支持深度链接
  - 路由守卫（基于认证状态）

**路由配置示例：**
```dart
final router = GoRouter(
  redirect: (context, state) {
    final isAuthenticated = authProvider.isAuthenticated;
    final isLoginRoute = state.matchedLocation == '/login';
    
    if (!isAuthenticated && !isLoginRoute) {
      return '/login';
    }
    
    if (isAuthenticated && isLoginRoute) {
      final role = authProvider.currentUser?.role;
      return role == 'admin' ? '/admin/home' : '/referee/home';
    }
    
    return null;
  },
  routes: [
    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    GoRoute(path: '/register', builder: (context, state) => RegisterScreen()),
    // 裁判端路由
    GoRoute(path: '/referee/home', builder: ...),
    // 管理员端路由
    GoRoute(path: '/admin/home', builder: ...),
  ],
);
```

### 4.4 UI/UX 设计

#### 4.4.1 设计系统
- **Material Design 3**：使用 Flutter 内置的 Material 3 组件
- **颜色方案**：
  - 主色：绿色系（代表运动）
  - 辅助色：蓝色（信息）、橙色（警告）、红色（错误）
  - 支持暗色模式
- **字体**：
  - 支持字体大小调节
  - 使用系统字体（SF Pro / Roboto）

#### 4.4.2 页面设计原则
1. **简洁明了**：每个页面只展示必要信息
2. **三步操作**：主要功能在三步内完成
3. **反馈及时**：操作后立即给出反馈（成功/错误提示）
4. **错误友好**：清晰的错误提示和处理建议

## 5. API 集成设计

### 5.1 Supabase 集成

#### 5.1.1 初始化配置
```dart
// config/supabase_config.dart
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'YOUR_SUPABASE_URL',
      anonKey: 'YOUR_SUPABASE_ANON_KEY',
    );
  }
  
  static SupabaseClient get client => Supabase.instance.client;
}
```

#### 5.1.2 认证服务实现
```dart
// services/auth_service.dart
class AuthService {
  final _supabase = SupabaseConfig.client;
  
  Future<AuthResponse> signUp(String email, String password, String role) async {
    // 1. 注册用户
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
    );
    
    // 2. 创建用户角色记录
    if (response.user != null) {
      await _supabase.from('users').insert({
        'id': response.user!.id,
        'email': email,
        'user_role': role,
      });
    }
    
    return response;
  }
  
  Future<AuthResponse> signIn(String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }
  
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
  
  User? get currentUser => _supabase.auth.currentUser;
  
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;
}
```

#### 5.1.3 数据服务实现示例
```dart
// services/match_service.dart
class MatchService {
  final _supabase = SupabaseConfig.client;
  
  // 创建比赛（仅管理员）
  Future<Map<String, dynamic>> createMatch(Map<String, dynamic> matchData) async {
    final response = await _supabase
      .from('matches')
      .insert(matchData)
      .select()
      .single();
    
    return response;
  }
  
  // 获取比赛列表（管理员看全部，裁判看被指派的）
  Future<List<Map<String, dynamic>>> getMatches() async {
    final response = await _supabase
      .from('matches')
      .select('*, match_assignments(*)')
      .order('match_time', ascending: true);
    
    return List<Map<String, dynamic>>.from(response);
  }
  
  // 实时监听比赛变化（使用 Realtime）
  Stream<List<Map<String, dynamic>>> watchMatches() {
    return _supabase
      .from('matches')
      .stream(primaryKey: ['id'])
      .order('match_time', ascending: true);
  }
}
```

### 5.2 错误处理策略

```dart
// utils/error_handler.dart
class ErrorHandler {
  static String getErrorMessage(dynamic error) {
    if (error is PostgrestException) {
      // Supabase 数据库错误
      return error.message;
    } else if (error is AuthException) {
      // 认证错误
      return _getAuthErrorMessage(error);
    } else {
      return '发生未知错误，请稍后重试';
    }
  }
  
  static String _getAuthErrorMessage(AuthException error) {
    switch (error.statusCode) {
      case 'invalid_credentials':
        return '邮箱或密码错误';
      case 'email_not_confirmed':
        return '请先验证邮箱';
      default:
        return error.message;
    }
  }
}
```

### 5.3 数据缓存策略

**本地存储方案：使用 Hive**

```dart
// services/cache_service.dart
class CacheService {
  static late Box _box;
  
  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox('app_cache');
  }
  
  // 缓存用户信息
  static Future<void> cacheUser(Map<String, dynamic> user) async {
    await _box.put('current_user', user);
  }
  
  // 获取缓存的用户信息
  static Map<String, dynamic>? getCachedUser() {
    return _box.get('current_user');
  }
}
```

## 6. 安全设计

### 6.1 认证安全
- **密码策略**：
  - 最小长度 8 位
  - 包含字母和数字
  - 使用 Supabase Auth 的密码加密（bcrypt）
- **会话管理**：
  - JWT Token 自动刷新
  - Token 过期时间：1 小时
  - 刷新 Token：7 天

### 6.2 数据权限控制（RLS）
- **行级安全（RLS）**：所有表都启用 RLS
- **策略原则**：
  - 用户可以查看和更新自己的数据
  - 管理员可以查看和管理所有数据
  - 裁判只能查看自己被指派的比赛

### 6.3 数据验证
- **前端验证**：表单输入校验（邮箱格式、必填字段等）
- **后端验证**：数据库约束（CHECK、NOT NULL、UNIQUE 等）
- **业务逻辑验证**：防止重复指派、时间冲突等

### 6.4 传输安全
- **HTTPS**：所有 API 请求通过 HTTPS
- **Supabase 默认支持**：无需额外配置

## 7. 部署设计

### 7.1 开发环境
- **本地开发**：Flutter 模拟器（iOS/Android）
- **测试数据**：Supabase 开发环境数据库

### 7.2 生产环境

#### 7.2.1 iOS 部署
- **TestFlight**：
  - 构建命令：`flutter build ipa`
  - 上传到 App Store Connect
  - 内部测试（邀请裁判和管理员）
- **证书管理**：使用自动签名或手动管理

#### 7.2.2 Android 部署
- **Google Play Internal Testing**：
  - 构建命令：`flutter build appbundle`
  - 上传到 Google Play Console
- **APK 直接分发**（可选）：用于快速测试

#### 7.2.3 Web 部署
- **Vercel**：
  - 连接 GitHub 仓库
  - 自动部署：`flutter build web`
  - 自定义域名配置

### 7.3 CI/CD 流程

```yaml
# .github/workflows/deploy.yml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy-web:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter build web
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
```

### 7.4 环境变量管理

```dart
// config/app_config.dart
class AppConfig {
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://your-project.supabase.co',
  );
  
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );
}
```

## 8. 性能优化设计

### 8.1 前端优化
- **懒加载**：列表页面使用 ListView.builder
- **图片优化**：使用缓存图片，压缩大图
- **状态管理优化**：避免不必要的重建
- **异步操作**：使用 FutureBuilder/StreamBuilder

### 8.2 数据库优化
- **索引**：为常用查询字段创建索引
- **查询优化**：避免 N+1 查询，使用 JOIN
- **分页加载**：大量数据使用分页

### 8.3 网络优化
- **请求合并**：减少网络请求次数
- **缓存策略**：本地缓存常用数据
- **离线支持**：使用 Hive 缓存关键数据

## 9. 测试设计

### 9.1 单元测试
- **测试覆盖**：核心业务逻辑 80%+ 覆盖率
- **测试文件结构**：`test/unit/services/`, `test/unit/models/`

### 9.2 集成测试
- **测试场景**：主要用户流程
- **测试工具**：flutter_test

### 9.3 手动测试
- **测试清单**：每个功能模块的测试项
- **测试环境**：开发环境 + 生产环境（TestFlight）

## 10. 后续扩展设计

### 10.1 推送通知（迭代 3）
- **FCM（Android）** + **APNs（iOS）**
- **集成方案**：firebase_messaging 插件
- **通知类型**：指派通知、确认提醒、比赛提醒

### 10.2 数据导出（迭代 3）
- **导出格式**：Excel (xlsx)
- **导出内容**：比赛列表、裁判指派情况
- **实现方案**：excel 插件 + 文件分享

### 10.3 智能匹配算法（迭代 3）
- **匹配规则**：
  - 区域匹配（偏好区域）
  - 级别匹配（比赛类型 vs 裁判等级）
  - 时间冲突检测
- **实现方案**：后端函数或客户端算法

## 11. 设计决策记录

### 11.1 为什么选择 Provider 而不是 Riverpod？
- **理由**：Provider 更简单，学习曲线平缓，足够 MVP 阶段使用
- **后续**：如果项目复杂度增加，可以迁移到 Riverpod

### 11.2 为什么使用 RLS 而不是应用层权限控制？
- **理由**：数据库层面的安全更可靠，防止前端绕过
- **优势**：即使用户直接访问数据库，也无法绕过权限

### 11.3 为什么 MVP 阶段不使用推送通知？
- **理由**：推送通知需要配置 FCM/APNs，复杂度高
- **替代**：应用内通知（轮询）满足 MVP 需求
- **后续**：迭代 3 添加推送通知

---

**文档版本：** 1.0  
**最后更新：** 2025-11-21  
**基于需求文档版本：** 1.1

