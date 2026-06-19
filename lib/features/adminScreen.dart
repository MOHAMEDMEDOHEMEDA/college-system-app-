import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:my_app/core/routes/app_router.dart';
import 'package:my_app/core/theme/cubit/theme_cubit.dart';
import 'package:my_app/features/settings/settings_screen.dart';

class FacultyAdminDashboard extends StatefulWidget {
  const FacultyAdminDashboard({super.key});

  @override
  State<FacultyAdminDashboard> createState() => _FacultyAdminDashboardState();
}

class _FacultyAdminDashboardState extends State<FacultyAdminDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool get desktop => MediaQuery.of(context).size.width > 900;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xffF8FAFC),
      drawer: Drawer(
        child: _buildSidebar(),
      ),
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: _dashboard(),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: _buildCollegesView(),
          ),
          const SettingsScreen(),
        ],
      ),
      bottomNavigationBar: !desktop
          ? Material(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(
                    icon: Icon(Icons.dashboard),
                    text: "Dashboard",
                  ),
                  Tab(
                    icon: Icon(Icons.school),
                    text: "Colleges",
                  ),
                  Tab(
                    icon: Icon(Icons.settings),
                    text: "Settings",
                  ),
                ],
              ),
            )
          : null,
    );
  }

  //==========================
  // APP BAR
  //==========================

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: .3,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.black),
        onPressed: () {
          _scaffoldKey.currentState?.openDrawer();
        },
      ),
      title: const Text(
        "Faculty System",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, state) {
            return IconButton(
              icon: Icon(
                state == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
              ),
              onPressed: () {
                context
                    .read<ThemeCubit>()
                    .toggleTheme(state != ThemeMode.dark);
              },
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              AppRouter.login,
            );
          },
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  //==========================
  // DASHBOARD
  //==========================

  Widget _dashboard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start, // Align to top
          children: [
            Expanded( // Prevents text overflow by constraining width
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Dashboard",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Overview of the faculty management system",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
              ),
              child: const Text("Announcements"),
            ),
          ],
        ),
        const SizedBox(height: 25),
        desktop
            ? Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: _statCard("Students", "30", Icons.people),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _statCard("Sections", "22", Icons.grid_view),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _statCard("Courses", "33", Icons.menu_book),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _statCard("Unread", "10", Icons.notifications),
                  ),
                ],
              )
            : GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.05, // Lowered from 1.3 to give more vertical space
                children: [
                  _statCard("Students", "30", Icons.people),
                  _statCard("Sections", "22", Icons.grid_view),
                  _statCard("Courses", "33", Icons.menu_book),
                  _statCard("Unread", "10", Icons.notifications),
                ],
              ),
        const SizedBox(height: 35),
        const Text(
          "Analytics",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        if (desktop) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _chartCard("Enrollment trend by semester", _lineChart()),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _chartCard("Enrollment status", _statusChart()),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _chartCard("Final grade distribution", _gradesChart()),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _chartCard("Attendance rate by course", _attendanceChart()),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _chartCard("Section capacity", _capacityChart()),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _chartCard("User roles", _rolesChart()),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _chartCard("Pass / fail by department", _passFailChart()),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _chartCard("Courses by level", _coursesChart()),
              ),
            ],
          ),
        ] else ...[
          _chartCard("Enrollment trend by semester", _lineChart()),
          const SizedBox(height: 15),
          _chartCard("Enrollment status", _statusChart()),
          const SizedBox(height: 15),
          _chartCard("Final grade distribution", _gradesChart()),
          const SizedBox(height: 15),
          _chartCard("Attendance rate by course", _attendanceChart()),
          const SizedBox(height: 15),
          _chartCard("Section capacity", _capacityChart()),
          const SizedBox(height: 15),
          _chartCard("User roles", _rolesChart()),
          const SizedBox(height: 15),
          _chartCard("Pass / fail by department", _passFailChart()),
          const SizedBox(height: 15),
          _chartCard("Courses by level", _coursesChart()),
        ],
        const SizedBox(height: 30),
        const Text(
          "QUICK LINKS",
          style: TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ActionChip(
              label: const Text("Colleges"),
              onPressed: () {},
            ),
            ActionChip(
              label: const Text("Courses"),
              onPressed: () {},
            ),
            ActionChip(
              label: const Text("Sections"),
              onPressed: () {},
            ),
            ActionChip(
              label: const Text("Enrollments"),
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  //==========================
  // STAT CARD
  //==========================

  Widget _statCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16), // Reduced padding slightly for better mobile fit
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xffE2E8F0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible( // Added flexible to prevent text overflow in title
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                icon,
                color: Colors.grey,
              ),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 36, // Reduced font size slightly
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Listed (max 100)",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12, // Ensure subtext stays small
            ),
          ),
        ],
      ),
    );
  }

  //==========================
  // CHART CARD
  //==========================

  Widget _chartCard(String title, Widget child) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xffE2E8F0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: child,
          ),
        ],
      ),
    );
  }

  //==========================
  // ENROLLMENT LINE CHART
  //==========================

  Widget _lineChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true, 
              reservedSize: 40, // Reserved size to prevent number overlap
            ), 
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30, // Reserved size to prevent label clipping
              getTitlesWidget: (value, meta) {
                const names = ["Sem1", "Sem2", "Sem3", "Sem4"];
                if (value >= 0 && value < names.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(names[value.toInt()]),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 30),
              FlSpot(1, 35),
              FlSpot(2, 41),
              FlSpot(3, 47),
            ],
            isCurved: true,
            barWidth: 4,
            dotData: FlDotData(show: true),
          )
        ],
      ),
    );
  }

  //==========================
  // STATUS PIE CHART
  //==========================

  Widget _statusChart() {
    return PieChart(
      PieChartData(
        centerSpaceRadius: 55,
        sectionsSpace: 3,
        sections: [
          PieChartSectionData(
            value: 70,
            color: Colors.blue,
            radius: 45,
            title: "70%",
          ),
          PieChartSectionData(
            value: 20,
            color: Colors.purple,
            radius: 45,
            title: "20%",
          ),
          PieChartSectionData(
            value: 10,
            color: Colors.pink,
            radius: 45,
            title: "10%",
          ),
        ],
      ),
    );
  }

  //==========================
  // FINAL GRADE DISTRIBUTION
  //==========================

  Widget _gradesChart() {
    return BarChart(
      BarChartData(
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: true),
        alignment: BarChartAlignment.spaceAround,
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const grades = ["A+", "A", "A-", "B+", "B", "B-", "C+", "C", "D+", "D"];
                if (value >= 0 && value < grades.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      grades[value.toInt()],
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 35,
            ),
          ),
        ),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 2)]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 3)]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 3)]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 2)]),
          BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 3)]),
          BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 4)]),
          BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 3)]),
          BarChartGroupData(x: 7, barRods: [BarChartRodData(toY: 3)]),
          BarChartGroupData(x: 8, barRods: [BarChartRodData(toY: 2)]),
          BarChartGroupData(x: 9, barRods: [BarChartRodData(toY: 2)]),
        ],
      ),
    );
  }

  //==========================
  // ATTENDANCE RATE
  //==========================

  Widget _attendanceChart() {
    return BarChart(
      BarChartData(
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 40),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const courses = ["CS101", "CS102", "CS201", "CS301", "CS401"];
                if (value >= 0 && value < courses.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      courses[value.toInt()],
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 92)]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 85)]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 88)]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 95)]),
          BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 81)]),
        ],
      ),
    );
  }

  //==========================
  // SECTION CAPACITY
  //==========================

  Widget _capacityChart() {
    return BarChart(
      BarChartData(
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const names = ["A", "B", "C", "D", "E"];
                if (value >= 0 && value < names.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(names[value.toInt()]),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 40)]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 35)]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 50)]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 25)]),
          BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 30)]),
        ],
      ),
    );
  }

  //==========================
  // USER ROLES
  //==========================

  Widget _rolesChart() {
    return PieChart(
      PieChartData(
        centerSpaceRadius: 55,
        sectionsSpace: 3,
        sections: [
          PieChartSectionData(
            value: 50,
            title: "Students",
            radius: 45,
            color: Colors.blue,
          ),
          PieChartSectionData(
            value: 20,
            title: "Faculty",
            radius: 45,
            color: Colors.green,
          ),
          PieChartSectionData(
            value: 15,
            title: "Admins",
            radius: 45,
            color: Colors.orange,
          ),
          PieChartSectionData(
            value: 15,
            title: "Staff",
            radius: 45,
            color: Colors.purple,
          ),
        ],
      ),
    );
  }

  //==========================
  // PASS / FAIL
  //==========================

  Widget _passFailChart() {
    return BarChart(
      BarChartData(
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: true),
        alignment: BarChartAlignment.spaceAround,
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const dep = ["CS", "IT", "IS", "AI"];
                if (value >= 0 && value < dep.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(dep[value.toInt()]),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        barGroups: [
          BarChartGroupData(x: 0, barsSpace: 4, barRods: [
            BarChartRodData(toY: 95, color: Colors.green),
            BarChartRodData(toY: 5, color: Colors.red),
          ]),
          BarChartGroupData(x: 1, barsSpace: 4, barRods: [
            BarChartRodData(toY: 90, color: Colors.green),
            BarChartRodData(toY: 10, color: Colors.red),
          ]),
          BarChartGroupData(x: 2, barsSpace: 4, barRods: [
            BarChartRodData(toY: 93, color: Colors.green),
            BarChartRodData(toY: 7, color: Colors.red),
          ]),
          BarChartGroupData(x: 3, barsSpace: 4, barRods: [
            BarChartRodData(toY: 87, color: Colors.green),
            BarChartRodData(toY: 13, color: Colors.red),
          ]),
        ],
      ),
    );
  }

  //==========================
  // COURSES BY LEVEL
  //==========================

  Widget _coursesChart() {
    return BarChart(
      BarChartData(
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const level = ["L1", "L2", "L3", "L4"];
                if (value >= 0 && value < level.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(level[value.toInt()]),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8)]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 12)]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 15)]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 18)]),
        ],
      ),
    );
  }

  DataRow _collegeRow(
    String college,
    String departments,
    String students,
    String status,
  ) {
    return DataRow(
      cells: [
        DataCell(Text(college)),
        DataCell(Text(departments)),
        DataCell(Text(students)),
        DataCell(
          Chip(
            label: Text(status),
          ),
        ),
      ],
    );
  }

  //==================================================
  // SIDEBAR
  //==================================================

  Widget _buildSidebar() {
    return SafeArea(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.blue.shade700,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    child: Icon(
                      Icons.school,
                      size: 30,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Faculty System",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Administration Panel",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            _drawerTitle("MAIN"),
            _drawerItem(Icons.dashboard, "Dashboard", 0),
            _drawerItem(Icons.account_balance, "Colleges", 1),
            _drawerItem(Icons.settings, "Settings", 2),
            const Divider(),
            _drawerTitle("ACADEMIC"),
            _simpleItem(Icons.menu_book, "Courses"),
            _simpleItem(Icons.groups, "Students"),
            _simpleItem(Icons.class_, "Sections"),
            _simpleItem(Icons.assignment, "Enrollments"),
            const Divider(),
            _drawerTitle("REPORTS"),
            _simpleItem(Icons.bar_chart, "Analytics"),
            _simpleItem(Icons.file_download, "Export Data"),
            _simpleItem(Icons.notifications, "Announcements"),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  //==================================================
  // COLLEGES VIEW (Search Field & Data Table)
  //==================================================

  Widget _buildCollegesView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Colleges Management",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),

        // Search Field
        TextField(
          decoration: InputDecoration(
            hintText: "Search colleges, departments, or statuses...",
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xffE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.blue, width: 2),
            ),
          ),
          onChanged: (value) {
            // TODO: Implement search filtering logic
          },
        ),

        const SizedBox(height: 25),

        // Data Table
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xffE2E8F0),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateProperty.resolveWith(
                  (states) => const Color(0xffF1F5F9),
                ),
                columns: const [
                  DataColumn(
                    label: Text(
                      "College Name",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      "Departments",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      "Total Students",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      "Status",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
                rows: [
                  _collegeRow("Computer Science", "4", "1,250", "Active"),
                  _collegeRow("Engineering", "6", "3,100", "Active"),
                  _collegeRow("Business Administration", "3", "2,400", "Active"),
                  _collegeRow("Medicine", "5", "1,800", "Review"),
                  _collegeRow("Arts & Design", "4", "950", "Active"),
                  _collegeRow("Law", "2", "1,100", "Maintenance"),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  //==================================================
  // DRAWER WIDGETS
  //==================================================

  Widget _drawerTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, int index) {
    final selected = _tabController.index == index;

    return ListTile(
      leading: Icon(
        icon,
        color: selected ? Colors.blue : Colors.grey,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.blue : Colors.black,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: selected,
      onTap: () {
        Navigator.pop(context);
        _tabController.animateTo(index);
      },
    );
  }

  Widget _simpleItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.grey,
      ),
      title: Text(title),
      onTap: () {},
    );
  }
}