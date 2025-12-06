import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PasienScreen extends StatefulWidget {
  const PasienScreen({super.key});

  @override
  State<PasienScreen> createState() => _PasienScreenState();
}

class _PasienScreenState extends State<PasienScreen> {
  final _searchController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isFilterActive = false;

  // Sample patient data
  final List<Patient> _allPatients = [
    Patient(
      id: 1,
      name: 'John Doe',
      createdAt: '15/01/2024 10:30',
      deletedAt: 'Active',
    ),
    Patient(
      id: 2,
      name: 'Jane Smith',
      createdAt: '16/01/2024 14:15',
      deletedAt: '17/01/2024 09:00',
    ),
    Patient(
      id: 3,
      name: 'Robert Johnson',
      createdAt: '18/01/2024 08:45',
      deletedAt: 'Active',
    ),
    Patient(
      id: 4,
      name: 'Emily Davis',
      createdAt: '19/01/2024 11:20',
      deletedAt: '20/01/2024 16:30',
    ),
    Patient(
      id: 5,
      name: 'Michael Wilson',
      createdAt: '21/01/2024 09:15',
      deletedAt: 'Active',
    ),
  ];

  List<Patient> _filteredPatients = [];

  @override
  void initState() {
    super.initState();
    _filteredPatients = _allPatients;
    _searchController.addListener(_filterPatients);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterPatients() {
    setState(() {
      _filteredPatients = _allPatients.where((patient) {
        final matchesSearch = patient.name
            .toLowerCase()
            .contains(_searchController.text.toLowerCase());
        final matchesDateRange = _startDate == null && _endDate == null ||
            (_isDateInRange(patient.createdAt));
        return matchesSearch && matchesDateRange;
      }).toList();
    });
  }

  bool _isDateInRange(String createdAt) {
    try {
      final createdDate = DateFormat('dd/MM/yyyy HH:mm').parse(createdAt);
      if (_startDate != null && createdDate.isBefore(_startDate!)) return false;
      if (_endDate != null) {
        final endOfDay = DateTime(
            _endDate!.year, _endDate!.month, _endDate!.day, 23, 59, 59);
        if (createdDate.isAfter(endOfDay)) return false;
      }
      return true;
    } catch (e) {
      return true;
    }
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _startDate = null;
      _endDate = null;
      _isFilterActive = false;
      _filteredPatients = _allPatients;
    });
  }

  Future<void> _selectStartDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        _isFilterActive = true;
        _filterPatients();
      });
    }
  }

  Future<void> _selectEndDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? DateTime.now(),
      firstDate: _startDate ?? DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _endDate = picked;
        _isFilterActive = true;
        _filterPatients();
      });
    }
  }

  void _handleUpload(String patientId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Upload data untuk pasien $patientId'),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: 'Tutup',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Filter Options'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Filter berdasarkan status:'),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _filteredPatients = _allPatients
                            .where((p) => p.deletedAt == 'Active')
                            .toList();
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text('Active'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _filteredPatients = _allPatients
                            .where((p) => p.deletedAt != 'Active')
                            .toList();
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text('Deleted'),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCloudIcon() {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(
        Icons.cloud_upload_outlined,
        size: 14,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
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
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  const SizedBox(height: 24),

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
                      Icons.people_alt_outlined,
                      size: 40,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Data Pasien',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kelola data pasien dan informasi medis',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 32),

                  // Search and Filter Section
                  Card(
                    elevation: 4,
                    shadowColor: colorScheme.shadow.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          // Search Bar
                          TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Cari pasien...',
                              prefixIcon: Icon(
                                Icons.search,
                                color: colorScheme.primary,
                              ),
                              suffixIcon: _searchController.text.isNotEmpty
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.clear,
                                        color: colorScheme.primary,
                                      ),
                                      onPressed: () {
                                        _searchController.clear();
                                        _filterPatients();
                                      },
                                    )
                                  : null,
                              filled: true,
                              fillColor: colorScheme.surfaceContainer,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide:
                                    BorderSide(color: colorScheme.outline),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: colorScheme.outline.withOpacity(0.5),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: colorScheme.primary,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Date Range and Buttons
                          Column(
                            children: [
                              // Date Range
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _selectStartDate,
                                      icon:
                                          Icon(Icons.calendar_today, size: 16),
                                      label: Text(
                                        _startDate != null
                                            ? DateFormat('dd/MM/yyyy')
                                                .format(_startDate!)
                                            : 'Start Date',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _selectEndDate,
                                      icon:
                                          Icon(Icons.calendar_today, size: 16),
                                      label: Text(
                                        _endDate != null
                                            ? DateFormat('dd/MM/yyyy')
                                                .format(_endDate!)
                                            : 'End Date',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // Filter and Reset Buttons
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: _showFilterDialog,
                                      icon: Icon(Icons.filter_list, size: 16),
                                      label: Text('Filter'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: colorScheme.primary,
                                        foregroundColor: colorScheme.onPrimary,
                                        padding:
                                            EdgeInsets.symmetric(vertical: 12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _resetFilters,
                                      icon: Icon(Icons.refresh, size: 16),
                                      label: Text('Reset'),
                                      style: OutlinedButton.styleFrom(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Patient Table
                  Card(
                    elevation: 4,
                    shadowColor: colorScheme.shadow.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        // Table Header
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color:
                                colorScheme.primaryContainer.withOpacity(0.3),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: Text('No',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold))),
                              Expanded(
                                  flex: 3,
                                  child: Text('Pasien',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold))),
                              Expanded(
                                  flex: 2,
                                  child: Text('Created At',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold))),
                              Expanded(
                                  flex: 2,
                                  child: Text('Deleted At',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold))),
                              Expanded(
                                  flex: 2,
                                  child: Text('Action',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold))),
                            ],
                          ),
                        ),

                        // Table Content
                        Container(
                          height: 300,
                          child: _filteredPatients.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.search_off,
                                        size: 48,
                                        color: colorScheme.onSurface
                                            .withOpacity(0.5),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'Tidak ada data pasien ditemukan',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: colorScheme.onSurface
                                                  .withOpacity(0.7),
                                            ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: _filteredPatients.length,
                                  itemBuilder: (context, index) {
                                    final patient = _filteredPatients[index];
                                    return Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 12),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            color: colorScheme.outline
                                                .withOpacity(0.2),
                                          ),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                              flex: 1,
                                              child: Text('${index + 1}')),
                                          Expanded(
                                              flex: 3,
                                              child: Text(patient.name)),
                                          Expanded(
                                              flex: 2,
                                              child: Text(patient.createdAt,
                                                  style:
                                                      TextStyle(fontSize: 12))),
                                          Expanded(
                                            flex: 2,
                                            child: Text(
                                              patient.deletedAt,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: patient.deletedAt ==
                                                        'Active'
                                                    ? Colors.green
                                                    : Colors.red,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: OutlinedButton.icon(
                                              onPressed: () => _handleUpload(
                                                  patient.id.toString()),
                                              icon: _buildCloudIcon(),
                                              label: Text(
                                                'Upload',
                                                style: TextStyle(fontSize: 11),
                                              ),
                                              style: OutlinedButton.styleFrom(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 8, vertical: 4),
                                                minimumSize: Size(0, 32),
                                                side: BorderSide(
                                                    color: colorScheme.primary),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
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

class Patient {
  final int id;
  final String name;
  final String createdAt;
  final String deletedAt;

  Patient({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.deletedAt,
  });
}
