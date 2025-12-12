import 'package:flutter/material.dart';
import 'package:telepacs/screens/medical_record/pasien_screen.dart';
import 'package:telepacs/screens/medical_record/studi_screen.dart';
import 'package:telepacs/screens/medical_record/series_screen.dart';
import 'package:telepacs/util/auth.dart';

class MedicalRecordsNavigator extends StatefulWidget {
  final int initialTab;

  const MedicalRecordsNavigator({super.key, this.initialTab = 0});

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
            Tab(text: 'Patients', icon: Icon(Icons.people)),
            Tab(text: 'Studies', icon: Icon(Icons.analytics)),
            Tab(text: 'Series', icon: Icon(Icons.view_list)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          PasienScreen(),
          StudiScreen(),
          SeriesScreen(),
        ],
      ),
    );
  }
}
