import 'package:flutter/material.dart';
import 'week1/campus_shell.dart';
import 'week2/api_dashboard_screen.dart';
import 'screens/progressive_analytics_screen.dart';
import 'screens/progressive_students_screen.dart';
import 'screens/device_dashboard_screen.dart';

void main() => runApp(const LpuWeek5App());

class LpuWeek5App extends StatelessWidget {
  const LpuWeek5App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'LPU Campus / Week 5',
        debugShowCheckedModeBanner: false,
        theme: campusTheme(),
        home: CampusShell(
          week: 5,
          apiBuilder: (_) => const ApiDashboardScreen(),
          sections: [
            CampusSection('Analytics', Icons.analytics_outlined, (_) => const ProgressiveAnalyticsScreen()),
            CampusSection('Students', Icons.school_outlined, (_) => const ProgressiveStudentsScreen()),
            CampusSection('Device', Icons.sensors_outlined, (_) => const DeviceDashboardScreen()),
          ],
        ),
      );
}
