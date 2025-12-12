import 'package:flutter/material.dart';
import 'package:telepacs/screens/home/dashboard_screen.dart';
import 'package:telepacs/screens/imaging/imaging_screen.dart';
import 'package:telepacs/widgets/medical_records_navigator.dart';
import 'package:telepacs/screens/profile/profile_screen.dart';
import 'package:telepacs/screens/setting/setting_screen.dart';
import 'package:telepacs/screens/about/about_screen.dart';
import 'package:telepacs/util/auth.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.primaryContainer,
                ],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.medical_services, size: 30),
                ),
                SizedBox(height: 8),
                Text(
                  'Telepacs',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Medical Imaging System',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          // Home/Dashboard
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context); // Close drawer
              // Navigate to dashboard if not already there
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardScreen()),
              );
            },
          ),

          // Imaging
          ListTile(
            leading: const Icon(Icons.image),
            title: const Text('Imaging'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ImagingScreen()),
              );
            },
          ),

          // Medical Records (with expansion)
          ExpansionTile(
            leading: const Icon(Icons.folder),
            title: const Text('Medical Records'),
            children: [
              ListTile(
                leading: const Icon(Icons.people),
                title: const Text('Patients'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const MedicalRecordsNavigator(initialTab: 0),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.analytics),
                title: const Text('Studies'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const MedicalRecordsNavigator(initialTab: 1),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.view_list),
                title: const Text('Series'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const MedicalRecordsNavigator(initialTab: 2),
                    ),
                  );
                },
              ),
            ],
          ),

          // Profile
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),

          // Settings (with About submenu)
          ExpansionTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            children: [
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('About'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutScreen()),
                  );
                },
              ),
            ],
          ),

          const Divider(),

          // Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () => Auth.logout(context),
          ),
        ],
      ),
    );
  }
}
