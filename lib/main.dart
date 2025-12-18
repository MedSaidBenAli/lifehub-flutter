import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_router.dart';
import 'firebase_options.dart';
import 'screens/loading_screen.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'services/api_service.dart';
import 'state/auth_provider.dart';
import 'state/explore_provider.dart';
import 'state/task_provider.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final init = Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(LifeHubApp(initFirebase: init));
}

class LifeHubApp extends StatelessWidget {
  const LifeHubApp({super.key, required this.initFirebase});

  final Future<FirebaseApp> initFirebase;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: initFirebase,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Erreur d\'initialisation Firebase : ${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          );
        }

        if (snapshot.connectionState != ConnectionState.done) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: LoadingScreen(message: 'Initialisation de l\'application...'),
          );
        }

        return MultiProvider(
          providers: [
            Provider(create: (_) => AuthService()),
            Provider(create: (_) => FirestoreService()),
            Provider(create: (_) => ApiService()),
            ChangeNotifierProvider(
              create: (context) =>
                  AuthProvider(authService: context.read<AuthService>()),
            ),
            ChangeNotifierProxyProvider<AuthProvider, TaskProvider>(
              create: (context) => TaskProvider(
                firestoreService: context.read<FirestoreService>(),
              ),
              update: (context, auth, tasks) {
                tasks ??= TaskProvider(
                  firestoreService: context.read<FirestoreService>(),
                );
                tasks.attachToUser(auth.user?.uid);
                return tasks;
              },
            ),
            ChangeNotifierProvider(
              create: (context) => ExploreProvider(
                apiService: context.read<ApiService>(),
              ),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'LifeHub',
            theme: AppTheme.light(),
            initialRoute: AppRouter.splash,
            onGenerateRoute: AppRouter.onGenerateRoute,
          ),
        );
      },
    );
  }
}
