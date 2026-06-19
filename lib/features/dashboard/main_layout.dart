import 'package:flutter/material.dart';
import 'package:my_app/features/dashboard/ui/dashboard_page.dart';
import 'package:my_app/features/profile/profile_screen.dart';
import 'package:my_app/features/settings/settings_screen.dart';
import 'package:my_app/features/enrollment/course_enrollment_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/profile/profile_repository.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final List<Widget> _pages = const [
    DashboardPage(),
    ProfileScreen(),
    CourseEnrollmentScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => ProfileRepository(),
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          body: TabBarView(
            children: _pages,
          ),
          bottomNavigationBar: const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(icon: Icon(Icons.dashboard), text: 'Dashboard'),
              Tab(icon: Icon(Icons.person), text: 'Profile'),
              Tab(icon: Icon(Icons.add_task), text: 'Enrollment'),
              Tab(icon: Icon(Icons.settings), text: 'Settings'),
            ],
          ),
        ),
      ),
    );
  }
}
