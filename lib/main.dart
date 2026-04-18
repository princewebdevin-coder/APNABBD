import 'package:flutter/material.dart';

import 'core/constants.dart';
import 'core/theme.dart';
import 'screens/dashboard/dashboard_screen.dart';

void main() {
  runApp(const ApnaBBDApp());
}

class ApnaBBDApp extends StatelessWidget {
  const ApnaBBDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      home: const DashboardScreen(),
    );
  }
}
