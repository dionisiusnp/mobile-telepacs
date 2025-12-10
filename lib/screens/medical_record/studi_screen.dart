import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';

class StudiScreen extends StatefulWidget {
  const StudiScreen({super.key});

  @override
  State<StudiScreen> createState() => _StudiScreenState();
}

class _StudiScreenState extends State<StudiScreen> {
  final _searchController = TextEditingController();
  String _selectedStatus = 'All'; // All, Available, Unavailable
  String _selectedStudyType = 'All'; // All, CT, MRI, X-ray, Ultrasound

  // Sample study data
  final List<Study> _allStudies = [
    Study(
      id: 1,
      pasien: 'John Doe',
      studi: 'CT Thorax',
      status: 'Available',
    ),
    Study(
      id: 2,
      pasien: 'Jane Smith',
      studi: 'MRI Brain',
      status: 'Unavailable',
    ),
    Study(
      id: 3,
      pasien: 'Robert Johnson',
      studi: 'X-ray Chest',
      status: 'Available',
    ),
    Study(
      id: 4,
      pasien: 'Emily Davis',
      studi: 'Ultrasound Abdomen',
      status: 'Available',
    ),
    Study(
      id: 5,
      pasien: 'Michael Wilson',
      studi: 'CT Abdomen',
      status: 'Unavailable',
    ),
    Study(
      id: 6,
      pasien: 'Sarah Anderson',
      studi: 'MRI Spine',
      status: 'Available',
    ),
    Study(
      id: 7,
      pasien: 'David Martinez',
      studi: 'X-ray Skull',
      status: 'Available',
    ),
    Study(
      id: 8,
      pasien: 'Lisa Martinez',
      studi: 'CT Head',
      status: 'Available',
    ),
    Study(
      id: 9,
      pasien: 'James Taylor',
      studi: 'Ultrasound Cardiac',
      status: 'Available',
    ),
    Study(
      id: 10,
      pasien: 'Jennifer White',
      studi: 'MRI Joint',
      status: 'Unavailable',
    ),
  ];

  List<Study> _filteredStudies = [];

  @override
  void initState() {
    super.initState();
    _filteredStudies = _allStudies;
    _searchController.addListener(_filterStudies);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterStudies() {
    setState(() {
      _filteredStudies = _allStudies.where((study) {
        final matchesSearch = study.studi
                .toLowerCase()
                .contains(_searchController.text.toLowerCase()) ||
            study.pasien
                .toLowerCase()
                .contains(_searchController.text.toLowerCase());
        final matchesStatus =
            _selectedStatus == 'All' || study.status == _selectedStatus;
        final matchesStudyType = _selectedStudyType == 'All' ||
            study.studi.contains(_selectedStudyType);
        return matchesSearch && matchesStatus && matchesStudyType;
      }).toList();
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedStatus = 'All';
      _selectedStudyType = 'All';
      _filteredStudies = _allStudies;
    });
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String? tempStatus = _selectedStatus;
        String? tempStudyType = _selectedStudyType;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Row(
                children: [
                  Icon(Icons.filter_list,
                      color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 8),
                  const Text('Filter Studi'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Status:',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  DropdownButton<String>(
                    value: tempStatus,
                    isExpanded: true,
                    items: ['All', 'Available', 'Unavailable'].map((status) {
                      return DropdownMenuItem(
                          value: status, child: Text(status));
                    }).toList(),
                    onChanged: (value) {
                      setDialogState(() => tempStatus = value);
                    },
                  ),
                  const SizedBox(height: 16),
                  Text('Study Type:',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  DropdownButton<String>(
                    value: tempStudyType,
                    isExpanded: true,
                    items: ['All', 'CT', 'MRI', 'X-ray', 'Ultrasound']
                        .map((study) {
                      return DropdownMenuItem(value: study, child: Text(study));
                    }).toList(),
                    onChanged: (value) {
                      setDialogState(() => tempStudyType = value);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedStatus = tempStatus ?? 'All';
                      _selectedStudyType = tempStudyType ?? 'All';
                    });
                    _filterStudies();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Terapkan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildStatusBadge(String status) {
    final isAvailable = status == 'Available';

    return Container(
      constraints: const BoxConstraints(maxWidth: 80),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isAvailable
            ? Colors.green.withValues(alpha: 0.1)
            : Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isAvailable ? Colors.green : Colors.red,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isAvailable ? Icons.check_circle : Icons.error,
            size: 14,
            color: isAvailable ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              status,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isAvailable ? Colors.green : Colors.red,
                fontWeight: FontWeight.w600,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudyIcon(String study) {
    IconData iconData;
    Color iconColor;

    if (study.contains('CT')) {
      iconData = Icons.scanner;
      iconColor = Colors.blue;
    } else if (study.contains('MRI')) {
      iconData = Icons.crop_free;
      iconColor = Colors.purple;
    } else if (study.contains('X-ray')) {
      iconData = Icons.broken_image;
      iconColor = Colors.orange;
    } else if (study.contains('Ultrasound')) {
      iconData = Icons.waves;
      iconColor = Colors.teal;
    } else {
      iconData = Icons.image;
      iconColor = Colors.grey;
    }

    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: iconColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(
        iconData,
        size: 14,
        color: iconColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Detail Studi',
        showLogout: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                colorScheme.primary.withValues(alpha: 0.1),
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
                          color: colorScheme.primary.withValues(alpha: 0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.medical_information_outlined,
                      size: 40,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Data Studi',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kelola data studi medis pasien',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 32),

                  // Search and Filter Section
                  Card(
                    elevation: 4,
                    shadowColor: colorScheme.shadow.withValues(alpha: 0.1),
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
                              hintText: 'Cari studi...',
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
                                        _filterStudies();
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
                                  color: colorScheme.outline
                                      .withValues(alpha: 0.5),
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

                          // Filter and Reset Buttons
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _showFilterDialog,
                                  icon: const Icon(Icons.filter_list, size: 16),
                                  label: const Text('Filter'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: colorScheme.primary,
                                    foregroundColor: colorScheme.onPrimary,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _resetFilters,
                                  icon: const Icon(Icons.refresh, size: 16),
                                  label: const Text('Reset'),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Study Table
                  Card(
                    elevation: 4,
                    shadowColor: colorScheme.shadow.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        // Table Header
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer
                                .withValues(alpha: 0.3),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                          ),
                          child: const Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Text(
                                  'No',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Text(
                                  'Pasien',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 4,
                                child: Text(
                                  'Studi',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Status',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Table Content
                        SizedBox(
                          height: 300,
                          child: _filteredStudies.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.search_off,
                                        size: 48,
                                        color: colorScheme.onSurface
                                            .withValues(alpha: 0.5),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Tidak ada data studi ditemukan',
                                        style: TextStyle(
                                          color: colorScheme.onSurface
                                              .withValues(alpha: 0.7),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: _filteredStudies.length,
                                  itemBuilder: (context, index) {
                                    final study = _filteredStudies[index];
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 12),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            color: colorScheme.outline
                                                .withValues(alpha: 0.2),
                                          ),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Text(
                                              '${index + 1}',
                                              style:
                                                  const TextStyle(fontSize: 12),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: Text(
                                              study.pasien,
                                              style:
                                                  const TextStyle(fontSize: 12),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 4,
                                            child: Row(
                                              children: [
                                                _buildStudyIcon(study.studi),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    study.studi,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child:
                                                _buildStatusBadge(study.status),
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

class Study {
  final int id;
  final String pasien;
  final String studi;
  final String status;

  Study({
    required this.id,
    required this.pasien,
    required this.studi,
    required this.status,
  });
}
