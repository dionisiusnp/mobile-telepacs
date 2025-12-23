import 'package:flutter/material.dart';
import 'package:telepacs/widgets/medical_records_navigator.dart';
import 'package:telepacs/widgets/app_drawer.dart';
import 'package:telepacs/screens/profile/profile_screen.dart';
import 'package:telepacs/screens/about/about_screen.dart';
import 'package:telepacs/util/auth.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Telepacs Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Auth.logout(context),
            tooltip: 'Logout',
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to Telepacs',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    const Text('Medical imaging management system'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Quick access cards
            Text('Quick Access', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _buildMedicalRecordsExpansionCard(context),
                _buildQuickAccessCard(
                  context,
                  'Profile',
                  Icons.person,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ProfileScreen()),
                  ),
                ),
                _buildQuickAccessCard(
                  context,
                  'About',
                  Icons.info,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutScreen()),
                  ),
                ),
                // Fourth spot empty for balance
                const SizedBox(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicalRecordsExpansionCard(BuildContext context) {
    return Card(
      child: ExpansionTile(
        leading: Icon(
          Icons.folder,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(
          'Medical Records',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        children: [
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('Studies'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MedicalRecordsNavigator(initialTab: 0),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.view_list),
            title: const Text('Series'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MedicalRecordsNavigator(initialTab: 1),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.image),
            title: const Text('Instances'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MedicalRecordsNavigator(initialTab: 2),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 32,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
