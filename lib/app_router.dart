import 'package:flutter/material.dart';

import 'models/article.dart';
import 'models/app_task.dart';
import 'screens/add_task_screen.dart';
import 'screens/explore_detail_screen.dart';
import 'screens/home_shell.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/task_detail_screen.dart';

class AppRouter {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const exploreDetail = '/explore-detail';
  static const taskDetail = '/task-detail';
  static const addTask = '/add-task';
  static const profile = '/profile';
  static const settings = '/settings';

  static Route<dynamic>? onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case home:
        final initialIndex = routeSettings.arguments as int? ?? 0;
        return MaterialPageRoute(
          builder: (_) => HomeShell(initialIndex: initialIndex),
        );
      case exploreDetail:
        final article = routeSettings.arguments as Article;
        return MaterialPageRoute(
          builder: (_) => ExploreDetailScreen(article: article),
        );
      case taskDetail:
        final task = routeSettings.arguments as AppTask;
        return MaterialPageRoute(
          builder: (_) => TaskDetailScreen(task: task),
        );
      case addTask:
        return MaterialPageRoute(builder: (_) => const AddTaskScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:
        return null;
    }
  }
}
