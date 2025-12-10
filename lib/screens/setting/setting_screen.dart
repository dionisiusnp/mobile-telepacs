import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/logout_button.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _autoSyncEnabled = true;
  String _selectedLanguage = 'Indonesia';
  String _selectedTheme = 'Light';

  final List<String> _languages = ['Indonesia', 'English', '中文', 'Español'];
  final List<String> _themes = ['Light', 'Dark', 'System'];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Pengaturan',
        showLogout: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                colorScheme.primary.withOpacity(0.1),
                colorScheme.surface,
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  // Header
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          colorScheme.primary,
                          colorScheme.primaryContainer,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.settings,
                      size: 40,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Pengaturan',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kelola preferensi aplikasi Anda',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 32),

                  // Settings Sections
                  _buildSettingsSection(
                    'Akun',
                    [
                      _buildSettingsTile(
                        'Profil Saya',
                        'Lihat dan edit profil Anda',
                        Icons.person,
                        () {
                          Navigator.pushNamed(context, '/profile');
                        },
                      ),
                      _buildSettingsTile(
                        'Keamanan',
                        'Password dan keamanan akun',
                        Icons.security,
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Fitur keamanan coming soon!'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _buildSettingsSection(
                    'Preferensi',
                    [
                      _buildSwitchTile(
                        'Notifikasi',
                        'Terima notifikasi dari aplikasi',
                        Icons.notifications,
                        _notificationsEnabled,
                        (value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                      ),
                      _buildDropdownTile(
                        'Bahasa',
                        'Pilih bahasa aplikasi',
                        Icons.language,
                        _selectedLanguage,
                        _languages,
                        (value) {
                          setState(() {
                            _selectedLanguage = value;
                          });
                        },
                      ),
                      _buildDropdownTile(
                        'Tema',
                        'Pilih tema aplikasi',
                        Icons.palette,
                        _selectedTheme,
                        _themes,
                        (value) {
                          setState(() {
                            _selectedTheme = value;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _buildSettingsSection(
                    'Data & Penyimpanan',
                    [
                      _buildSwitchTile(
                        'Sinkronisasi Otomatis',
                        'Sinkronkan data secara otomatis',
                        Icons.sync,
                        _autoSyncEnabled,
                        (value) {
                          setState(() {
                            _autoSyncEnabled = value;
                          });
                        },
                      ),
                      _buildSettingsTile(
                        'Cadangkan Data',
                        'Buat cadangan data Anda',
                        Icons.backup,
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Fitur cadangan data coming soon!'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                      _buildSettingsTile(
                        'Hapus Cache',
                        'Hapus cache aplikasi',
                        Icons.delete_sweep,
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Cache berhasil dihapus!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _buildSettingsSection(
                    'Tentang',
                    [
                      _buildSettingsTile(
                        'Versi Aplikasi',
                        'Versi 1.0.0',
                        Icons.info,
                        () {
                          showAboutDialog(
                            context: context,
                            applicationName: 'Mobile Telepacs',
                            applicationVersion: '1.0.0',
                            applicationIcon: const Icon(Icons.medical_services),
                            children: [
                              const Text(
                                  'Aplikasi Mobile Telepacs untuk mengelola rekam medis dan imaging medis.'),
                            ],
                          );
                        },
                      ),
                      _buildSettingsTile(
                        'Kebijakan Privasi',
                        'Lihat kebijakan privasi kami',
                        Icons.privacy_tip,
                        () {
                          Navigator.pushNamed(context, '/about');
                        },
                      ),
                      _buildSettingsTile(
                        'Syarat & Ketentuan',
                        'Lihat syarat dan ketentuan',
                        Icons.description,
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Syarat & ketentuan coming soon!'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
          ),
        ),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsTile(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: colorScheme.primary,
      ),
    );
  }

  Widget _buildDropdownTile(
    String title,
    String subtitle,
    IconData icon,
    String value,
    List<String> items,
    Function(String) onChanged,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: DropdownButton<String>(
        value: value,
        onChanged: (newValue) {
          if (newValue != null) {
            onChanged(newValue);
          }
        },
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
      ),
    );
  }
}
