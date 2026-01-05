import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:telepacs/model/studi_model.dart';
import 'package:telepacs/util/api_service.dart';
import 'package:telepacs/widgets/medical_records_navigator.dart';

class StudiesScreen extends StatefulWidget {
  const StudiesScreen({super.key});

  @override
  State<StudiesScreen> createState() => _StudiesScreenState();
}

class _StudiesScreenState extends State<StudiesScreen> {
  final _searchController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isFilterActive = false;
  bool _isLoading = true;
  String? _errorMessage;

  List<StudyModel> _allStudies = [];
  List<StudyModel> _filteredStudies = [];

  // Enhanced responsive utility function for Studies table width
  double _getTableWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 360) return 700.0; // Small mobile
    if (screenWidth < 480) return 800.0; // Standard mobile
    if (screenWidth < 768) return 900.0; // Tablet
    return 1000.0; // Desktop
  }

  double _getResponsiveFontSize(BuildContext context, double baseSize) {
    return MediaQuery.of(context).size.width < 480 ? baseSize - 1 : baseSize;
  }

  @override
  void initState() {
    super.initState();
    _filteredStudies = _allStudies;
    _searchController.addListener(_filterStudies);
    _fetchStudies();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchStudies() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await ApiService.getStudies();
      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        _allStudies = data.map((item) => StudyModel.fromJson(item)).toList();
        _filterStudies();
      } else {
        _errorMessage = 'Failed to load studies';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterStudies() {
    setState(() {
      _filteredStudies = _allStudies.where((study) {
        final matchesSearch =
            (study.studyDescription ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ) ||
            (study.patient?.nameDicom ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ) ||
            (study.modality ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            );
        final matchesDateRange =
            _startDate == null && _endDate == null ||
            (_isDateInRange(study.createdAt));
        return matchesSearch && matchesDateRange;
      }).toList();
    });
  }

  bool _isDateInRange(DateTime? createdAt) {
    if (createdAt == null) return true;
    if (_startDate != null && createdAt.isBefore(_startDate!)) return false;
    if (_endDate != null) {
      final endOfDay = DateTime(
        _endDate!.year,
        _endDate!.month,
        _endDate!.day,
        23,
        59,
        59,
      );
      if (createdAt.isAfter(endOfDay)) return false;
    }
    return true;
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _startDate = null;
      _endDate = null;
      _isFilterActive = false;
      _filteredStudies = _allStudies;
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
        _filterStudies();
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
        _filterStudies();
      });
    }
  }

  void _handleStudyAction(String studyId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Aksi untuk study $studyId'),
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

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Filter Studies'),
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
                        _filteredStudies = _allStudies
                            .where((s) => s.retentionStatus == 'archived')
                            .toList();
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text('Archived'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _filteredStudies = _allStudies
                            .where((s) => s.retentionStatus != 'archived')
                            .toList();
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text('Active'),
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

  Widget _buildStudyIcon(String? modality) {
    IconData iconData;
    Color iconColor;

    if (modality == null) {
      iconData = Icons.image;
      iconColor = Colors.grey;
    } else if (modality.contains('CT')) {
      iconData = Icons.scanner;
      iconColor = Colors.blue;
    } else if (modality.contains('MRI')) {
      iconData = Icons.psychology;
      iconColor = Colors.purple;
    } else if (modality.contains('XR') || modality.contains('X-ray')) {
      iconData = Icons.broken_image;
      iconColor = Colors.orange;
    } else if (modality.contains('US')) {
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
      child: Icon(iconData, size: 14, color: iconColor),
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
                      Icons.medical_services_outlined,
                      size: 40,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Data Studies',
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
                                borderSide: BorderSide(
                                  color: colorScheme.outline,
                                ),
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
                                      icon: Icon(
                                        Icons.calendar_today,
                                        size: 16,
                                      ),
                                      label: Text(
                                        _startDate != null
                                            ? DateFormat(
                                                'dd/MM/yyyy',
                                              ).format(_startDate!)
                                            : 'Start Date',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _selectEndDate,
                                      icon: Icon(
                                        Icons.calendar_today,
                                        size: 16,
                                      ),
                                      label: Text(
                                        _endDate != null
                                            ? DateFormat(
                                                'dd/MM/yyyy',
                                              ).format(_endDate!)
                                            : 'End Date',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          // Table Header
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer.withOpacity(
                                0.3,
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                              ),
                            ),
                            child: SizedBox(
                              width: _getTableWidth(context),
                              child: Row(
                                children: [
                                  Container(
                                    width: 50,
                                    child: Text(
                                      'No',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: _getResponsiveFontSize(
                                          context,
                                          11,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 150,
                                    child: Text(
                                      'Patient',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: _getResponsiveFontSize(
                                          context,
                                          11,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 200,
                                    child: Text(
                                      'Study',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: _getResponsiveFontSize(
                                          context,
                                          11,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 80,
                                    child: Text(
                                      'Modality',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: _getResponsiveFontSize(
                                          context,
                                          11,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 120,
                                    child: Text(
                                      'Date',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: _getResponsiveFontSize(
                                          context,
                                          11,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Table Content
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Container(
                              height: 300,
                              width: _getTableWidth(context),
                              child: _isLoading
                                  ? Center(child: CircularProgressIndicator())
                                  : _errorMessage != null
                                  ? Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.error,
                                            size: 48,
                                            color: colorScheme.error,
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            _errorMessage!,
                                            style: TextStyle(
                                              color: colorScheme.error,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : _filteredStudies.isEmpty
                                  ? Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.search_off,
                                            size: 48,
                                            color: colorScheme.onSurface
                                                .withOpacity(0.5),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            'Tidak ada data studi ditemukan',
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
                                      itemCount: _filteredStudies.length,
                                      itemBuilder: (context, index) {
                                        final study = _filteredStudies[index];
                                        return InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    MedicalRecordsNavigator(
                                                      initialTab: 1,
                                                      studyId: study.id,
                                                    ),
                                              ),
                                            );
                                          },
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: colorScheme.outline
                                                      .withOpacity(0.2),
                                                ),
                                              ),
                                            ),
                                            child: SizedBox(
                                              width: _getTableWidth(context),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    child: Text('${index + 1}'),
                                                  ),
                                                  Container(
                                                    width: 150,
                                                    child: Text(
                                                      study
                                                              .patient
                                                              ?.nameDicom ??
                                                          'N/A',
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 2,
                                                      style: TextStyle(
                                                        fontSize:
                                                            _getResponsiveFontSize(
                                                              context,
                                                              12,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 200,
                                                    child: Row(
                                                      children: [
                                                        _buildStudyIcon(
                                                          study.modality,
                                                        ),
                                                        SizedBox(width: 6),
                                                        Expanded(
                                                          child: Text(
                                                            study.studyDescription ??
                                                                'N/A',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            maxLines: 2,
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize:
                                                                  _getResponsiveFontSize(
                                                                    context,
                                                                    12,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 80,
                                                    child: Text(
                                                      study.modality ?? 'N/A',
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(
                                                        fontSize:
                                                            _getResponsiveFontSize(
                                                              context,
                                                              12,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 120,
                                                    child: Text(
                                                      study.studyDate != null
                                                          ? DateFormat(
                                                              'dd/MM/yyyy',
                                                            ).format(
                                                              DateTime.parse(
                                                                study
                                                                    .studyDate!,
                                                              ),
                                                            )
                                                          : 'N/A',
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(
                                                        fontSize:
                                                            _getResponsiveFontSize(
                                                              context,
                                                              12,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 50,
                                                    alignment: Alignment.center,
                                                    child: IconButton(
                                                      onPressed: () {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (_) =>
                                                                MedicalRecordsNavigator(
                                                                  initialTab: 1,
                                                                  studyId:
                                                                      study.id,
                                                                ),
                                                          ),
                                                        );
                                                      },
                                                      icon: Icon(
                                                        Icons.chevron_right,
                                                        color:
                                                            colorScheme.primary,
                                                        size: 20,
                                                      ),
                                                      iconSize: 20,
                                                      padding: EdgeInsets.zero,
                                                      constraints:
                                                          BoxConstraints(
                                                            minWidth: 40,
                                                            minHeight: 40,
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                          ),

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
