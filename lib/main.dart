import 'package:app_descuento_virtual/core/constants/app_routes.dart';
import 'package:app_descuento_virtual/core/theme/app_theme.dart';
import 'package:app_descuento_virtual/presentation/views/splash/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AppDescuentoVirtualApp());
}

class AppDescuentoVirtualApp extends StatelessWidget {
  const AppDescuentoVirtualApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Descuento Virtual',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.home: (context) => const Scaffold(
              body: Center(
                child: Text('Home Screen pendiente'),
              ),
            ),
      },
    );
  }
}