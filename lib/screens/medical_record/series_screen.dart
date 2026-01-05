import 'package:flutter/material.dart';
import 'package:telepacs/model/series_model.dart';
import 'package:telepacs/util/api_service.dart';
import 'package:telepacs/widgets/medical_records_navigator.dart';

class SeriesScreen extends StatefulWidget {
  final int? studyId;

  const SeriesScreen({super.key, this.studyId});

  @override
  State<SeriesScreen> createState() => _SeriesScreenState();
}

class _SeriesScreenState extends State<SeriesScreen> {
  final _searchController = TextEditingController();
  bool _isFilterActive = false;
  String _selectedStatus = 'All'; // All, Available, Unavailable
  String _selectedModality = 'All'; // All, CT, MRI, X-ray, etc.
  bool _isLoading = true;
  String? _errorMessage;

  List<SeriesModel> _allSeries = [];
  List<SeriesModel> _filteredSeries = [];

  // Enhanced responsive utility function for Series table width
  double _getTableWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 360) return 750.0; // Small mobile
    if (screenWidth < 480) return 850.0; // Standard mobile
    if (screenWidth < 768) return 950.0; // Tablet
    return 1050.0; // Desktop
  }

  double _getResponsiveFontSize(BuildContext context, double baseSize) {
    return MediaQuery.of(context).size.width < 480 ? baseSize - 1 : baseSize;
  }

  @override
  void initState() {
    super.initState();
    _filteredSeries = _allSeries;
    _searchController.addListener(_filterSeries);
    _fetchSeries();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchSeries() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await ApiService.getSeries();
      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        _allSeries = data.map((item) => SeriesModel.fromJson(item)).toList();
        if (widget.studyId != null) {
          _allSeries = _allSeries
              .where((series) => series.studyId == widget.studyId)
              .toList();
        }
        _filterSeries();
      } else {
        _errorMessage = 'Failed to load series';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterSeries() {
    setState(() {
      _filteredSeries = _allSeries.where((series) {
        final matchesSearch =
            (series.seriesDescription ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ) ||
            (series.modality ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ) ||
            (series.study?.studyDescription ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            );
        final matchesStatus =
            _selectedStatus == 'All' ||
            (_selectedStatus == 'Available' && series.isMultiframe == 0) ||
            (_selectedStatus == 'Unavailable' && series.isMultiframe == 1);
        final matchesModality =
            _selectedModality == 'All' ||
            (series.modality ?? '').contains(_selectedModality);
        return matchesSearch && matchesStatus && matchesModality;
      }).toList();
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedStatus = 'All';
      _selectedModality = 'All';
      _isFilterActive = false;
      _filteredSeries = _allSeries;
    });
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String? tempStatus = _selectedStatus;
        String? tempModality = _selectedModality;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Row(
                children: [
                  Icon(
                    Icons.filter_list,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text('Filter Series'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status:',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  DropdownButton<String>(
                    value: tempStatus,
                    isExpanded: true,
                    items: ['All', 'Available', 'Unavailable'].map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setDialogState(() => tempStatus = value);
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Modality:',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  DropdownButton<String>(
                    value: tempModality,
                    isExpanded: true,
                    items: ['All', 'CT', 'MRI', 'XR', 'US', 'NM', 'PT'].map((
                      modality,
                    ) {
                      return DropdownMenuItem(
                        value: modality,
                        child: Text(modality),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setDialogState(() => tempModality = value);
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
                      _selectedModality = tempModality ?? 'All';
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

  Widget _buildStatusBadge(int? isMultiframe) {
    final colorScheme = Theme.of(context).colorScheme;
    final isAvailable = isMultiframe == 0;

    return Flexible(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 70),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: isAvailable
              ? Colors.green.withValues(alpha: 0.1)
              : Colors.red.withValues(alpha: 0.1),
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
                isAvailable ? 'Available' : 'Unavailable',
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

  Widget _buildModalityIcon(String? modality) {
    IconData iconData;
    Color iconColor;

    if (modality == null) {
      iconData = Icons.image;
      iconColor = Colors.grey;
    } else if (modality.contains('CT')) {
      iconData = Icons.scanner;
      iconColor = Colors.blue;
    } else if (modality.contains('MRI') || modality.contains('MR')) {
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
        color: iconColor.withValues(alpha: 0.1),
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
                                borderSide: BorderSide(
                                  color: colorScheme.outline,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: colorScheme.outline.withValues(
                                    alpha: 0.5,
                                  ),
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
                                      vertical: 12,
                                    ),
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
                                      vertical: 12,
                                    ),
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
                            color: colorScheme.primaryContainer.withValues(
                              alpha: 0.3,
                            ),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                          ),
child: SizedBox(
                             width: _getTableWidth(context),
                             child: Row(
                               children: [
                                 SizedBox(
                                   width: 50,
                                   child: Text(
                                     'No',
                                     style: TextStyle(
                                       fontWeight: FontWeight.bold,
                                       fontSize: _getResponsiveFontSize(context, 11),
                                     ),
                                   ),
                                 ),
                                 SizedBox(
                                   width: 200,
                                   child: Text(
                                     'Study',
                                     style: TextStyle(
                                       fontWeight: FontWeight.bold,
                                       fontSize: _getResponsiveFontSize(context, 11),
                                     ),
                                   ),
                                 ),
                                 SizedBox(
                                   width: 220,
                                   child: Text(
                                     'Series',
                                     style: TextStyle(
                                       fontWeight: FontWeight.bold,
                                       fontSize: _getResponsiveFontSize(context, 11),
                                     ),
                                   ),
                                 ),
                                 SizedBox(
                                   width: 80,
                                   child: Text(
                                     'Modality',
                                     style: TextStyle(
                                       fontWeight: FontWeight.bold,
                                       fontSize: _getResponsiveFontSize(context, 11),
                                     ),
                                   ),
                                 ),
                                 SizedBox(
                                   width: 100,
                                   child: Text(
                                     'Status',
                                     style: TextStyle(
                                       fontWeight: FontWeight.bold,
                                       fontSize: _getResponsiveFontSize(context, 11),
                                     ),
                                   ),
                                 ),
                                 SizedBox(
                                   width: 60,
                                   child: Text(
                                     'Actions',
                                     style: TextStyle(
                                       fontWeight: FontWeight.bold,
                                       fontSize: _getResponsiveFontSize(context, 11),
                                     ),
                                   ),
                                 ),
                               ],
                             ),
                                  ),
                                ),
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Study',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 120,
                                  child: Text(
                                    'Series',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 80,
                                  child: Text(
                                    'Modality',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 80,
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
                        ),

                        // Table Content
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Container(
                            height: 400,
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
                                : _filteredSeries.isEmpty
                                ? Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.search_off,
                                          size: 48,
                                          color: colorScheme.onSurface
                                              .withValues(alpha: 0.5),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Tidak ada data series ditemukan',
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
                                    itemCount: _filteredSeries.length,
                                    itemBuilder: (context, index) {
                                      final series = _filteredSeries[index];
                                      return InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  MedicalRecordsNavigator(
                                                    initialTab: 2,
                                                    seriesId: series.id,
                                                  ),
                                            ),
                                          );
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 12,
                                          ),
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
                                                flex: 2,
                                                child: Text(
                                                  '${index + 1}',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  series
                                                          .study
                                                          ?.studyDescription ??
                                                      'N/A',
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  series.seriesDescription ??
                                                      'N/A',
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 2,
                                                child: Row(
                                                  children: [
                                                    _buildModalityIcon(
                                                      series.modality,
                                                    ),
                                                    SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        series.modality ??
                                                            'N/A',
                                                        overflow: TextOverflow
                                                            .ellipsis,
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
                                                child: _buildStatusBadge(
                                                  series.isMultiframe,
                                                ),
                                              ),
                                              Icon(
                                                Icons.chevron_right,
                                                color: colorScheme.primary,
                                                size: 20,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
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
