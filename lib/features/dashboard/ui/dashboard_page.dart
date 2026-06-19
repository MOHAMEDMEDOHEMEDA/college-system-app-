import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:ui';
import 'dart:async';

import 'package:my_app/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:my_app/features/dashboard/data/repositories/mock_dashboard_repository.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 800;

    return BlocProvider(
      create: (_) => DashboardCubit(MockDashboardRepository())..loadDashboard(),
      child: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const Scaffold(
              backgroundColor: Color(0xFF0F172A),
              body: Center(child: CircularProgressIndicator(color: Colors.cyanAccent)),
            );
          } else if (state is DashboardLoaded) {
            final data = state.data;
            final schedule = state.schedule;

            return Scaffold(
              backgroundColor: const Color(0xFF0F172A), // Minimal Luxury Dark Theme
              drawer: isDesktop ? null : const _MobileDrawer(),
              body: Row(
                children: [
                  if (isDesktop) const _DesktopSidebar(),
                  Expanded(
                    child: SafeArea(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1. Animated Header with Notification Bell
                            _AnimatedHeader(studentName: data.studentName),
                            const SizedBox(height: 24),

                            // 2. Glassmorphic Student Profile Context Banner
                            _StudentContextBanner(
                              major: data.major,
                              semester: data.currentSemester,
                            ),
                            const SizedBox(height: 24),

                            // 3. Staggered Entrance Academic Metric Grid
                            _AnimatedMetricGrid(data: data),
                            const SizedBox(height: 24),

                            // 4. Interactive CGPA Progress Timeline Line Chart
                            const Text(
                              'GPA Progression',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            const SizedBox(height: 12),
                            const _InteractiveGpaChart(),
                            const SizedBox(height: 24),

                            // 5. Timetable Timeline Section with Hover/Tap Scale Animations
                            Text(
                              "Today's Classes",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _TimetableTimelineList(schedule: schedule),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (state is DashboardError) {
            return Scaffold(
              backgroundColor: const Color(0xFF0F172A),
              body: Center(child: Text('Error: ${state.message}', style: const TextStyle(color: Colors.redAccent))),
            );
          }
          return const Scaffold(
            backgroundColor: const Color(0xFF0F172A),
            body: Center(child: Text('No data Available', style: TextStyle(color: Colors.white))),
          );
        },
      ),
    );
  }
}

/// ---------- Sidebar Navigation (Desktop Layout) ----------
class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar();

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      backgroundColor: const Color(0xFF1E293B),
      selectedIndex: 0,
      onDestinationSelected: (_) {},
      labelType: NavigationRailLabelType.all,
      unselectedIconTheme: const IconThemeData(color: Colors.white54),
      selectedIconTheme: const IconThemeData(color: Colors.cyanAccent),
      unselectedLabelTextStyle: const TextStyle(color: Colors.white54),
      selectedLabelTextStyle: const TextStyle(color: Colors.cyanAccent),
      destinations: const [
        NavigationRailDestination(icon: Icon(Icons.dashboard), label: Text('Dashboard')),
        NavigationRailDestination(icon: Icon(Icons.person), label: Text('Profile')),
        NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
        NavigationRailDestination(icon: Icon(Icons.add_task), label: Text('Enrollment')),
      ],
    );
  }
}

/// ---------- Drawer Navigation (Mobile Layout) ----------
class _MobileDrawer extends StatelessWidget {
  const _MobileDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1E293B),
      child: ListView(
        children: const [
          DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF0F172A)),
            child: Text('Academic Hub', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          ListTile(leading: Icon(Icons.dashboard, color: Colors.cyanAccent), title: Text('Dashboard', style: TextStyle(color: Colors.white))),
          ListTile(leading: Icon(Icons.person, color: Colors.white70), title: Text('Profile', style: TextStyle(color: Colors.white70))),
          ListTile(leading: Icon(Icons.settings, color: Colors.white70), title: Text('Settings', style: TextStyle(color: Colors.white70))),
          ListTile(leading: Icon(Icons.add_task, color: Colors.white70), title: Text('Enrollment', style: TextStyle(color: Colors.white70))),
        ],
      ),
    );
  }
}

/// ---------- Animated Header Widget ----------
class _AnimatedHeader extends StatefulWidget {
  final String studentName;
  const _AnimatedHeader({required this.studentName});

  @override
  State<_AnimatedHeader> createState() => _AnimatedHeaderState();
}

class _AnimatedHeaderState extends State<_AnimatedHeader> with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;
  late final AnimationController _bellController;
  late final Animation<double> _bellShake;
  Timer? _bellTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 1000), vsync: this);
    _slide = Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    _bellController = AnimationController(duration: const Duration(milliseconds: 500), vsync: this);
    _bellShake = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.12), weight: 25),
      TweenSequenceItem(tween: Tween(begin: 0.12, end: -0.12), weight: 25),
      TweenSequenceItem(tween: Tween(begin: -0.12, end: 0.08), weight: 25),
      TweenSequenceItem(tween: Tween(begin: 0.08, end: 0.0), weight: 25),
    ]).animate(CurvedAnimation(parent: _bellController, curve: Curves.easeInOut));

    _bellTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (mounted) _bellController.forward(from: 0);
    });
  }

  @override
  void dispose() {
    _bellTimer?.cancel();
    _controller.dispose();
    _bellController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _fade,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Welcome, ${widget.studentName}!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            AnimatedBuilder(
              animation: _bellShake,
              builder: (context, child) => Transform.rotate(angle: _bellShake.value, child: child),
              child: const Icon(Icons.notifications_active_outlined, size: 28, color: Colors.purpleAccent),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------- Glassmorphic Student Context Banner ----------
class _StudentContextBanner extends StatelessWidget {
  final String major;
  final String semester;
  const _StudentContextBanner({required this.major, required this.semester});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.cyanAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.school_outlined, color: Colors.cyanAccent, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(major, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(semester, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------- Animated Metrics Grid Layer ----------
class _AnimatedMetricGrid extends StatelessWidget {
  final dynamic data; // Accepts your student data entity safely
  const _AnimatedMetricGrid({required this.data});

  @override
  Widget build(BuildContext context) {
    final metrics = [
      _MetricItem(icon: Icons.star_border_rounded, label: 'Cumulative GPA', value: '${data.cgpa}', color: Colors.amberAccent),
      _MetricItem(icon: Icons.book_outlined, label: 'Earned Credits', value: '${data.completedCredits} / 132', color: Colors.cyanAccent),
      _MetricItem(icon: Icons.emoji_events_outlined, label: 'Academic Status', value: data.academicStanding, color: Colors.greenAccent),
      _MetricItem(icon: Icons.calendar_today_outlined, label: 'Current Term', value: data.currentSemester, color: Colors.purpleAccent),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(
            metrics.length,
            (i) => _StaggeredItemEntry(
              index: i,
              child: SizedBox(
                width: isWide ? (constraints.maxWidth / 2) - 8 : constraints.maxWidth,
                child: GlassContainer(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(metrics[i].icon, size: 28, color: metrics[i].color),
                        const SizedBox(height: 12),
                        Text(metrics[i].label, style: const TextStyle(fontSize: 13, color: Colors.white54)),
                        const SizedBox(height: 4),
                        Text(metrics[i].value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MetricItem {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  _MetricItem({required this.icon, required this.label, required this.value, required this.color});
}

/// ---------- Staggered Transition Coordinator ----------
class _StaggeredItemEntry extends StatefulWidget {
  final int index;
  final Widget child;
  const _StaggeredItemEntry({required this.index, required this.child});

  @override
  State<_StaggeredItemEntry> createState() => _StaggeredItemEntryState();
}

class _StaggeredItemEntryState extends State<_StaggeredItemEntry> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<Offset> _offset;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 500), vsync: this);
    Future.delayed(Duration(milliseconds: widget.index * 120), () {
      if (mounted) _ctrl.forward();
    });
    _offset = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(position: _offset, child: FadeTransition(opacity: _opacity, child: widget.child));
  }
}

/// ---------- Interactive GPA Progression Line Chart ----------
class _InteractiveGpaChart extends StatefulWidget {
  const _InteractiveGpaChart();

  @override
  State<_InteractiveGpaChart> createState() => _InteractiveGpaChartState();
}

class _InteractiveGpaChartState extends State<_InteractiveGpaChart> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _drawAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);
    _drawAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  // Dynamic coordinates tracking typical university GPA terms over time
  List<FlSpot> get _gpaTimelineSpots => const [
        FlSpot(1, 3.1), // Term 1
        FlSpot(2, 3.4), // Term 2
        FlSpot(3, 3.25),// Term 3
        FlSpot(4, 3.55),// Term 4
        FlSpot(5, 3.72),// Term 5 (Current)
      ];

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          height: 200,
          child: AnimatedBuilder(
            animation: _drawAnim,
            builder: (context, _) {
              final movingSpots = _gpaTimelineSpots
                  .map((spot) => FlSpot(spot.x, spot.y * _drawAnim.value))
                  .toList();

              return LineChart(
                LineChartData(
                  lineTouchData: const LineTouchData(enabled: true),
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: movingSpots,
                      isCurved: true,
                      color: Colors.cyanAccent,
                      barWidth: 4,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(radius: 4, color: Colors.purpleAccent, strokeWidth: 2, strokeColor: Colors.white);
                        },
                      ),
                      belowBarData: BarAreaData(show: true, color: Colors.cyanAccent.withOpacity(0.08)),
                    ),
                  ],
                  minX: 1,
                  maxX: 5,
                  minY: 0,
                  maxY: 4.0, // Standard GPA Upper Bound Ceiling
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// ---------- Timetable Timeline Section Layer ----------
class _TimetableTimelineList extends StatelessWidget {
  final List<dynamic> schedule;
  const _TimetableTimelineList({required this.schedule});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: schedule.map((dayMap) {
        final day = dayMap['day'] as String;
        final slots = dayMap['slots'] as List<dynamic>;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
              child: Text(
                day[0].toUpperCase() + day.substring(1),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.purpleAccent),
              ),
            ),
            ...slots.map((slot) => _TimelineItemTile(slot: slot)).toList(),
            const SizedBox(height: 8),
          ],
        );
      }).toList(),
    );
  }
}

class _TimelineItemTile extends StatefulWidget {
  final dynamic slot;
  const _TimelineItemTile({required this.slot});

  @override
  State<_TimelineItemTile> createState() => _TimelineItemTileState();
}

class _TimelineItemTileState extends State<_TimelineItemTile> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 150), vsync: this);
    _scale = Tween<double>(begin: 1.0, end: 1.015).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  void _handleHover(bool active) => active ? _ctrl.forward() : _ctrl.reverse();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final start = widget.slot['startTime'];
    final end = widget.slot['endTime'];
    final subject = widget.slot['subject'];
    final room = widget.slot['room'];

    return MouseRegion(
      onEnter: (_) => _handleHover(true),
      onExit: (_) => _handleHover(false),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, child) => Transform.scale(
          scale: _scale.value,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: ListTile(
              leading: const Icon(Icons.access_time_rounded, color: Colors.cyanAccent),
              title: Text(subject, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
              subtitle: Text("$start - $end • Room $room", style: TextStyle(color: Colors.white.withOpacity(0.6))),
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------- Global Glassmorphic Container Layer Base ----------
class GlassContainer extends StatelessWidget {
  final Widget child;
  const GlassContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: child,
        ),
      ),
    );
  }
}