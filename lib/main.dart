import 'package:ezgigs/core/constant/app_colors.dart';
import 'package:ezgigs/providers/auth_provider.dart';
import 'package:ezgigs/providers/explore_provider.dart';
import 'package:ezgigs/providers/home_provider.dart';
import 'package:ezgigs/providers/navigation_provider.dart';
import 'package:ezgigs/ui/screens/auth/sign_in_screen.dart';
import 'package:ezgigs/ui/screens/main/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..init()),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ExploreProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EzGigs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Jost',
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
      ),
      home: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          if (auth.isInitializing) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return auth.isLoggedIn ? const MainScreen() : const SignInScreen();
        },
      ),
    );
  }
}
