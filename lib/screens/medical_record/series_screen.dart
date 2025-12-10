import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';

class SeriesScreen extends StatefulWidget {
  const SeriesScreen({super.key});

  @override
  State<SeriesScreen> createState() => _SeriesScreenState();
}

class _SeriesScreenState extends State<SeriesScreen> {
  final _searchController = TextEditingController();
  bool _isFilterActive = false;
  String _selectedStatus = 'All'; // All, Available, Unavailable
  String _selectedStudy = 'All'; // All, CT, MRI, X-ray, etc.

  // Sample series data
  final List<Series> _allSeries = [
    // P001 - John Doe
    Series(
      id: 1,
      noPasien: 'P001',
      namaPasien: 'John Doe',
      study: 'CT Thorax',
      series: 'Scout View',
      status: 'Available',
    ),
    Series(
      id: 2,
      noPasien: 'P001',
      namaPasien: 'John Doe',
      study: 'CT Thorax',
      series: 'Axel Brain',
      status: 'Unavailable',
    ),

    // P002 - Jane Smith
    Series(
      id: 3,
      noPasien: 'P002',
      namaPasien: 'Jane Smith',
      study: 'MRI Brain',
      series: 'T1 Weighted',
      status: 'Unavailable',
    ),
    Series(
      id: 4,
      noPasien: 'P002',
      namaPasien: 'Jane Smith',
      study: 'MRI Brain',
      series: 'T2 Weighted',
      status: 'Available',
    ),

    // P003 - Robert Johnson
    Series(
      id: 5,
      noPasien: 'P003',
      namaPasien: 'Robert Johnson',
      study: 'CT Abdomen',
      series: 'Scout View',
      status: 'Available',
    ),
    Series(
      id: 6,
      noPasien: 'P003',
      namaPasien: 'Robert Johnson',
      study: 'CT Abdomen',
      series: 'Axial View',
      status: 'Available',
    ),

    // P004 - Emily Davis
    Series(
      id: 7,
      noPasien: 'P004',
      namaPasien: 'Emily Davis',
      study: 'X-ray Chest',
      series: 'AP View',
      status: 'Unavailable',
    ),
    Series(
      id: 8,
      noPasien: 'P004',
      namaPasien: 'Emily Davis',
      study: 'X-ray Chest',
      series: 'Lateral View',
      status: 'Available',
    ),

    // P005 - Michael Wilson
    Series(
      id: 9,
      noPasien: 'P005',
      namaPasien: 'Michael Wilson',
      study: 'Ultrasound Abdomen',
      series: 'Transverse',
      status: 'Available',
    ),
    Series(
      id: 10,
      noPasien: 'P005',
      namaPasien: 'Michael Wilson',
      study: 'Ultrasound Abdomen',
      series: 'Longitudinal',
      status: 'Available',
    ),
  ];

  List<Series> _filteredSeries = [];

  @override
  void initState() {
    super.initState();
    _filteredSeries = _allSeries;
    _searchController.addListener(_filterSeries);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterSeries() {
    setState(() {
      _filteredSeries = _allSeries.where((series) {
        final matchesSearch = series.study
                .toLowerCase()
                .contains(_searchController.text.toLowerCase()) ||
            series.series
                .toLowerCase()
                .contains(_searchController.text.toLowerCase()) ||
            series.noPasien
                .toLowerCase()
                .contains(_searchController.text.toLowerCase()) ||
            series.namaPasien
                .toLowerCase()
                .contains(_searchController.text.toLowerCase());
        final matchesStatus =
            _selectedStatus == 'All' || series.status == _selectedStatus;
        final matchesStudy =
            _selectedStudy == 'All' || series.study.contains(_selectedStudy);
        return matchesSearch && matchesStatus && matchesStudy;
      }).toList();
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedStatus = 'All';
      _selectedStudy = 'All';
      _isFilterActive = false;
      _filteredSeries = _allSeries;
    });
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String? tempStatus = _selectedStatus;
        String? tempStudy = _selectedStudy;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Row(
                children: [
                  Icon(Icons.filter_list,
                      color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 8),
                  Text('Filter Series'),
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
                    value: tempStudy,
                    isExpanded: true,
                    items: ['All', 'CT', 'MRI', 'X-ray', 'Ultrasound']
                        .map((study) {
                      return DropdownMenuItem(value: study, child: Text(study));
                    }).toList(),
                    onChanged: (value) {
                      setDialogState(() => tempStudy = value);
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
                      _selectedStudy = tempStudy ?? 'All';
                    });
                    _filterSeries();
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

  void _handleSeriesAction(String seriesId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Aksi untuk series $seriesId'),
        backgroundColor: Colors.blue,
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

  Widget _buildStatusBadge(String status) {
    final colorScheme = Theme.of(context).colorScheme;
    final isAvailable = status == 'Available';

    return Flexible(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 70),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: isAvailable
              ? Colors.green.withOpacity(0.1)
              : Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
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
              size: 12,
              color: isAvailable ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 2),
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
      iconData = Icons.psychology;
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
        color: iconColor.withOpacity(0.1),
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
        title: 'Detail Series',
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
                      Icons.medical_services_outlined,
                      size: 40,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Data Series',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kelola data series dan studi medis',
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
                              hintText: 'Cari series...',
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
                                        _filterSeries();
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

                  // Series Table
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
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color:
                                colorScheme.primaryContainer.withOpacity(0.3),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                          ),
                          child: const Row(
                            children: [
                              Expanded(
                                  flex: 2,
                                  child: Text('No',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11))),
                              Expanded(
                                  flex: 3,
                                  child: Text('Nama',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11))),
                              Expanded(
                                  flex: 3,
                                  child: Text('Study',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11))),
                              Expanded(
                                  flex: 3,
                                  child: Text('Series',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11))),
                              Expanded(
                                  flex: 2,
                                  child: Text('Status',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11))),
                            ],
                          ),
                        ),

                        // Table Content
                        Container(
                          height: 400,
                          child: _filteredSeries.isEmpty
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
                                      const SizedBox(height: 8),
                                      Text(
                                        'Tidak ada data series ditemukan',
                                        style: TextStyle(
                                          color: colorScheme.onSurface
                                              .withOpacity(0.7),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: _filteredSeries.length,
                                  itemBuilder: (context, index) {
                                    final series = _filteredSeries[index];
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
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
                                              flex: 2,
                                              child: Text(series.noPasien,
                                                  style: const TextStyle(
                                                      fontSize: 12))),
                                          Expanded(
                                              flex: 3,
                                              child: Text(series.namaPasien,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                      fontSize: 12))),
                                          Expanded(
                                            flex: 3,
                                            child: Row(
                                              children: [
                                                _buildStudyIcon(series.study),
                                                const SizedBox(width: 6),
                                                Expanded(
                                                  child: Text(
                                                    series.study,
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
                                              flex: 3,
                                              child: Text(series.series,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                      fontSize: 12))),
                                          Expanded(
                                            flex: 2,
                                            child: _buildStatusBadge(
                                                series.status),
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

class Series {
  final int id;
  final String noPasien;
  final String namaPasien;
  final String study;
  final String series;
  final String status;

  Series({
    required this.id,
    required this.noPasien,
    required this.namaPasien,
    required this.study,
    required this.series,
    required this.status,
  });
}
