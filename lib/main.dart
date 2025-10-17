import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_task_social_media/providers/auth_provider.dart';
import 'package:flutter_task_social_media/providers/posts_provider.dart';
import 'package:flutter_task_social_media/providers/user_provider.dart';
import 'package:flutter_task_social_media/screens/home_screen.dart';
import 'package:flutter_task_social_media/screens/login_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => PostsProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Initialize auth state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthProvider>().initializeAuth();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (authProvider.status == AuthStatus.initial || authProvider.status == AuthStatus.loading) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }

        return MaterialApp(
          title: 'Flutter Social UI',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primaryColor: Colors.blueGrey,
            useMaterial3: true,
          ),
          home: authProvider.isAuthenticated ? const HomeScreen() : const LoginScreen(),
        );
      },
    );
  }
}