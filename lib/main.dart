import 'package:flutter/material.dart';
import 'screens/home_dashboard_page.dart';
import 'theme/app_colors.dart';

void main() => runApp(const EnergyBeeApp());

class EnergyBeeApp extends StatelessWidget {
  const EnergyBeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        useMaterial3: true,

        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: AppColors.secondary, // #1C1C1E
          indicatorColor: Color(0xFF1E88FF),
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
      ),
      home: const HomeDashboardPage(),
    );
  }
}
