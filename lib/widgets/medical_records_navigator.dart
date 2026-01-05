import 'package:flutter/material.dart';
import 'package:telepacs/screens/medical_record/studies_screen.dart';
import 'package:telepacs/screens/medical_record/series_screen.dart';
import 'package:telepacs/screens/medical_record/instances_screen.dart';
import 'package:telepacs/util/auth.dart';
import 'package:telepacs/widgets/app_drawer.dart';

class MedicalRecordsNavigator extends StatefulWidget {
  final int initialTab;
  final int? studyId;
  final int? seriesId;

  const MedicalRecordsNavigator({
    super.key,
    this.initialTab = 0,
    this.studyId,
    this.seriesId,
  });

  @override
  State<MedicalRecordsNavigator> createState() =>
      _MedicalRecordsNavigatorState();
}

class _MedicalRecordsNavigatorState extends State<MedicalRecordsNavigator>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTab,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
            tooltip: 'Open menu',
          ),
        ),
        title: const Text('Medical Records'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Auth.logout(context),
            tooltip: 'Logout',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Studies', icon: Icon(Icons.analytics)),
            Tab(text: 'Series', icon: Icon(Icons.view_list)),
            Tab(text: 'Instances', icon: Icon(Icons.image)),
          ],
        ),
      ),
      drawer: const AppDrawer(),
      body: TabBarView(
        controller: _tabController,
        children: [
          const StudiesScreen(),
          SeriesScreen(studyId: widget.studyId),
          InstancesScreen(seriesId: widget.seriesId),
        ],
      ),
    );
  }
}
