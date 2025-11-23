# Referee App - 裁判应用

裁判应用是一个用于管理比赛和裁判指派的跨平台应用（支持 iOS/Android/Web）。

## 技术栈

- **前端框架**: Flutter (Dart)
- **后端服务**: Supabase (PostgreSQL + Auth + Storage)
- **状态管理**: Provider
- **路由管理**: GoRouter
- **本地存储**: Hive

## 项目结构

```
lib/
├── main.dart                    # 应用入口
├── app.dart                     # 应用根组件
├── config/                      # 配置文件
│   ├── supabase_config.dart     # Supabase 配置
│   ├── app_config.dart          # 应用配置
│   └── router_config.dart       # 路由配置
├── models/                      # 数据模型（待实现）
├── services/                    # 服务层（待实现）
├── providers/                   # 状态管理（待实现）
├── screens/                     # 页面（待实现）
├── widgets/                     # 共享组件（待实现）
└── utils/                       # 工具类（待实现）
```

## 环境配置

### 1. 安装 Flutter

确保已安装 Flutter SDK（版本 >= 3.0.0）。参考 [Flutter 官方文档](https://flutter.dev/docs/get-started/install)。

### 2. 配置 Supabase

1. 在 [Supabase](https://supabase.com) 创建项目
2. 获取项目 URL 和匿名 Key
3. 配置到 `start.sh` 脚本中，或使用环境变量

详细说明见：[Supabase 配置指南](docs/项目文件说明/1.1-项目初始化和基础配置/Supabase配置信息说明.md)

### 3. 安装依赖

```bash
flutter pub get
```

## 运行项目

### 使用启动脚本（推荐）

```bash
./start.sh
```

### 手动运行

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://your-project-id.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key-here
```

## 开发进度

当前处于**迭代 1（MVP 核心功能）**阶段。

- [x] 任务 1.1: 项目初始化和基础配置
- [ ] 任务 1.2: 数据库表结构和 RLS 策略
- [ ] 任务 1.3: 数据模型定义
- [ ] 任务 1.4: 认证服务实现
- ...（更多任务见 `.spec-workflow/specs/referee-app/tasks.md`）

## 相关文档

### 项目规范文档
- 需求文档: `.spec-workflow/specs/referee-app/requirements.md`
- 设计文档: `.spec-workflow/specs/referee-app/design.md`
- 任务列表: `.spec-workflow/specs/referee-app/tasks.md`

### 项目文件说明
- 📁 **文件说明目录**: `docs/项目文件说明/`
  - [文件说明总览](docs/项目文件说明/README.md) - 所有文档的索引
  - [任务 1.1 文档](docs/项目文件说明/1.1-项目初始化和基础配置/README.md) - 任务 1.1 相关文档

### 版本管理
- [Git 版本管理指南](Git版本管理指南.md) - Git 和 GitHub 使用指南

## Dashboard 使用

启动 Spec Workflow Dashboard：

```bash
./启动Dashboard.sh
```

然后访问：http://localhost:5000/#/specs

## 许可证

私有项目

---

**最后更新**: 2025-01-21
