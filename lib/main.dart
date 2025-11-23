import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'config/supabase_config.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化 Hive（本地存储）
  await Hive.initFlutter();

  // 初始化 Supabase
  await SupabaseConfig.initialize();

  runApp(const RefereeApp());
}

