import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for each field
  final _usernameController = TextEditingController(text: 'john_doe');
  final _namaController = TextEditingController(text: 'John Doe');
  final _tanggalLahirController = TextEditingController(text: '15/01/1990');
  final _emailController = TextEditingController(text: 'john.doe@example.com');
  final _phoneController = TextEditingController(text: '+62 812-3456-7890');
  final _passwordController = TextEditingController(text: '********');

  // State variables
  bool _isEditMode = false;
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  // Individual field edit states
  bool _isEditingUsername = false;
  bool _isEditingNama = false;
  bool _isEditingTanggalLahir = false;
  bool _isEditingEmail = false;
  bool _isEditingPhone = false;
  bool _isEditingPassword = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _namaController.dispose();
    _tanggalLahirController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _toggleEditMode() {
    setState(() {
      _isEditMode = !_isEditMode;
      if (!_isEditMode) {
        // Cancel all individual edits
        _isEditingUsername = false;
        _isEditingNama = false;
        _isEditingTanggalLahir = false;
        _isEditingEmail = false;
        _isEditingPhone = false;
        _isEditingPassword = false;
      }
    });
  }

  void _toggleFieldEdit(String field) {
    setState(() {
      switch (field) {
        case 'username':
          _isEditingUsername = !_isEditingUsername;
          break;
        case 'nama':
          _isEditingNama = !_isEditingNama;
          break;
        case 'tanggal_lahir':
          _isEditingTanggalLahir = !_isEditingTanggalLahir;
          break;
        case 'email':
          _isEditingEmail = !_isEditingEmail;
          break;
        case 'phone':
          _isEditingPhone = !_isEditingPhone;
          break;
        case 'password':
          _isEditingPassword = !_isEditingPassword;
          break;
      }
    });
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 1, 15),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _tanggalLahirController.text =
            '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  String? _validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username tidak boleh kosong';
    }
    if (value.length < 3) {
      return 'Username minimal 3 karakter';
    }
    if (value.length > 20) {
      return 'Username maksimal 20 karakter';
    }
    return null;
  }

  String? _validateNama(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    if (value.length < 2) {
      return 'Nama minimal 2 karakter';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Masukkan email yang valid';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'No. handphone tidak boleh kosong';
    }
    if (!RegExp(
            r'^[\+]?[(]?[0-9]{1,4}[)]?[-\s\.]?[(]?[0-9]{1,4}[)]?[-\s\.]?[0-9]{1,9}$')
        .hasMatch(value)) {
      return 'Masukkan no. handphone yang valid';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }
    return null;
  }

  Future<void> _handleSave() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        // TODO: Implement save logic
        await Future.delayed(const Duration(seconds: 2));

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Profil berhasil diperbarui!'),
              backgroundColor: Colors.green,
            ),
          );
          _toggleEditMode();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gagal memperbarui profil: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  Widget _buildProfileField({
    required String label,
    required String value,
    required IconData icon,
    required String fieldKey,
    bool isPassword = false,
    TextEditingController? controller,
    String? Function(String?)? validator,
  }) {
    final isEditing = _getFieldEditingState(fieldKey);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          if (isEditing)
            TextFormField(
              controller: controller,
              obscureText: isPassword && !_isPasswordVisible,
              validator: validator,
              keyboardType: fieldKey == 'phone'
                  ? TextInputType.phone
                  : fieldKey == 'email'
                      ? TextInputType.emailAddress
                      : TextInputType.text,
              inputFormatters: fieldKey == 'phone'
                  ? [FilteringTextInputFormatter.digitsOnly]
                  : null,
              decoration: InputDecoration(
                prefixIcon:
                    Icon(icon, color: Theme.of(context).colorScheme.primary),
                suffixIcon: isPassword
                    ? IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      )
                    : fieldKey == 'tanggal_lahir'
                        ? IconButton(
                            icon: Icon(Icons.calendar_today,
                                color: Theme.of(context).colorScheme.primary),
                            onPressed: _selectDate,
                          )
                        : null,
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceContainer,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: Theme.of(context).colorScheme.outline),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                      color: Theme.of(context)
                          .colorScheme
                          .outline
                          .withOpacity(0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.primary, width: 2),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.error, width: 2),
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(
                    color:
                        Theme.of(context).colorScheme.outline.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(12),
                color: Theme.of(context).colorScheme.surface,
              ),
              child: Row(
                children: [
                  Icon(icon,
                      color: Theme.of(context).colorScheme.primary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isPassword ? '••••••••' : value,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                  ),
                  if (_isEditMode)
                    IconButton(
                      icon: Icon(Icons.edit_outlined,
                          color: Theme.of(context).colorScheme.primary),
                      onPressed: () => _toggleFieldEdit(fieldKey),
                      constraints:
                          const BoxConstraints(minWidth: 40, minHeight: 40),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  bool _getFieldEditingState(String fieldKey) {
    switch (fieldKey) {
      case 'username':
        return _isEditingUsername;
      case 'nama':
        return _isEditingNama;
      case 'tanggal_lahir':
        return _isEditingTanggalLahir;
      case 'email':
        return _isEditingEmail;
      case 'phone':
        return _isEditingPhone;
      case 'password':
        return _isEditingPassword;
      default:
        return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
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

                  // Profile Header
                  Container(
                    width: 100,
                    height: 100,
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
                      Icons.person,
                      size: 50,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    _namaController.text,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '@${_usernameController.text}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 32),

                  // Profile Card
                  Card(
                    elevation: 8,
                    shadowColor: colorScheme.shadow.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header with Edit Mode Toggle
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Informasi Profil',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onSurface,
                                      ),
                                ),
                                TextButton.icon(
                                  onPressed: _toggleEditMode,
                                  icon: Icon(
                                    _isEditMode
                                        ? Icons.close
                                        : Icons.edit_outlined,
                                    color: colorScheme.primary,
                                  ),
                                  label: Text(
                                    _isEditMode ? 'Batal' : 'Edit',
                                    style:
                                        TextStyle(color: colorScheme.primary),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            // Profile Fields
                            _buildProfileField(
                              label: 'Username',
                              value: _usernameController.text,
                              icon: Icons.person_outline,
                              fieldKey: 'username',
                              controller: _usernameController,
                              validator: _validateUsername,
                            ),
                            _buildProfileField(
                              label: 'Nama Lengkap',
                              value: _namaController.text,
                              icon: Icons.badge_outlined,
                              fieldKey: 'nama',
                              controller: _namaController,
                              validator: _validateNama,
                            ),
                            _buildProfileField(
                              label: 'Tanggal Lahir',
                              value: _tanggalLahirController.text,
                              icon: Icons.calendar_today_outlined,
                              fieldKey: 'tanggal_lahir',
                              controller: _tanggalLahirController,
                            ),
                            _buildProfileField(
                              label: 'Email',
                              value: _emailController.text,
                              icon: Icons.email_outlined,
                              fieldKey: 'email',
                              controller: _emailController,
                              validator: _validateEmail,
                            ),
                            _buildProfileField(
                              label: 'No. Handphone',
                              value: _phoneController.text,
                              icon: Icons.phone_outlined,
                              fieldKey: 'phone',
                              controller: _phoneController,
                              validator: _validatePhone,
                            ),
                            _buildProfileField(
                              label: 'Password',
                              value: '********',
                              icon: Icons.lock_outline,
                              fieldKey: 'password',
                              isPassword: true,
                              controller: _passwordController,
                              validator: _validatePassword,
                            ),
                            const SizedBox(height: 32),

                            // Action Buttons
                            if (_isEditMode) ...[
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : _handleSave,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: colorScheme.primary,
                                    foregroundColor: colorScheme.onPrimary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 2,
                                  ),
                                  child: _isLoading
                                      ? SizedBox(
                                          height: 24,
                                          width: 24,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              colorScheme.onPrimary,
                                            ),
                                          ),
                                        )
                                      : Text(
                                          'Simpan Perubahan',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: colorScheme.onPrimary,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: OutlinedButton(
                                  onPressed: () {
                                    // TODO: Implement logout functionality
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Logout berhasil!'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: colorScheme.error,
                                    side: BorderSide(color: colorScheme.error),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    'Keluar',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: colorScheme.error,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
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
}
