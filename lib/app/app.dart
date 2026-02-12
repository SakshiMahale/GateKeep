import 'package:flutter/material.dart';
import 'router.dart';
import 'theme.dart';

class GateKeepApp extends StatelessWidget {
  const GateKeepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GATEKEEP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      //initialRoute: AppRouter.splash,
      initialRoute: AppRouter.guardDashboard,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
