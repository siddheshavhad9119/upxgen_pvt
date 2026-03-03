import 'package:flutter/material.dart';
//import '../widgets/common_widgets.dart';
import 'package:upxgen/features/employer/work_list/presentation/posted_job_tab.dart';
import 'package:upxgen/features/employer/work_list/presentation/accepted_job_tab.dart';
import 'package:upxgen/features/employer/work_list/presentation/requested_job_tab.dart';

class WorkListScreen extends StatefulWidget {
  const WorkListScreen({super.key});

  @override
  State<WorkListScreen> createState() => _WorkListScreenState();
}

class _WorkListScreenState extends State<WorkListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _bottomNavIndex = 3;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: Column(
        children: [
          // ── App Header
          AppBar(title: Text("work list")),

          // ── Tab Bar
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF2563EB),
              unselectedLabelColor: const Color(0xFF94A3B8),
              indicatorColor: const Color(0xFF2563EB),
              indicatorWeight: 3,
              labelStyle: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
              tabs: const [
                Tab(text: 'POSTED JOB'),
                Tab(text: 'REQUESTED JOB'),
                Tab(text: 'ACCEPTED JOB'),
              ],
            ),
          ),

          // ── Tab Content (Each separate screen)
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                PostedJobScreen(), // ← screens/posted_job_screen.dart
                RequestedJobScreen(), // ← screens/requested_job_screen.dart
                AcceptedJobScreen(), // ← screens/accepted_job_screen.dart
              ],
            ),
          ),
        ],
      ),

      // ── Bottom Navigation
      /*bottomNavigationBar: AppBottomNav(
        currentIndex: _bottomNavIndex,
        onTap: (index) => setState(() => _bottomNavIndex = index),
      ),*/
    );
  }
}
