import 'package:flutter/material.dart';
import 'package:telepacs/model/instances_model.dart';
import 'package:telepacs/screens/imaging/imaging_screen.dart';
import 'package:telepacs/util/api_service.dart';

class InstancesScreen extends StatefulWidget {
  final int? seriesId;

  const InstancesScreen({super.key, this.seriesId});

  @override
  State<InstancesScreen> createState() => _InstancesScreenState();
}

class _InstancesScreenState extends State<InstancesScreen> {
  final _searchController = TextEditingController();
  String _selectedStatus = 'All'; // All, Available, Unavailable
  String _selectedModality = 'All'; // All, CT, MRI, X-ray, Ultrasound
  bool _isLoading = true;
  String? _errorMessage;

  List<InstancesModel> _allInstances = [];
  List<InstancesModel> _filteredInstances = [];

  @override
  void initState() {
    super.initState();
    _filteredInstances = _allInstances;
    _searchController.addListener(_filterInstances);
    _fetchInstances();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchInstances() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await ApiService.getInstances();
      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        _allInstances = data
            .map((item) => InstancesModel.fromJson(item))
            .toList();
        if (widget.seriesId != null) {
          _allInstances = _allInstances
              .where((instance) => instance.seriesId == widget.seriesId)
              .toList();
        }
        _filterInstances();
      } else {
        _errorMessage = 'Failed to load instances';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterInstances() {
    setState(() {
      _filteredInstances = _allInstances.where((instance) {
        final matchesSearch =
            (instance.sopInstanceUid ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ) ||
            (instance.series?.seriesDescription ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ) ||
            (instance.imageType ?? '').toLowerCase().contains(
              _searchController.text.toLowerCase(),
            );
        final matchesStatus =
            _selectedStatus == 'All' ||
            (_selectedStatus == 'Available' && instance.converted == 1) ||
            (_selectedStatus == 'Unavailable' && instance.converted == 0);
        final matchesModality =
            _selectedModality == 'All' ||
            (instance.series?.seriesDescription ?? '').toLowerCase().contains(
              _selectedModality.toLowerCase(),
            );
        return matchesSearch && matchesStatus && matchesModality;
      }).toList();
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedStatus = 'All';
      _selectedModality = 'All';
      _filteredInstances = _allInstances;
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
                  const Text('Filter Instances'),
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
                    'Series Type:',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  DropdownButton<String>(
                    value: tempModality,
                    isExpanded: true,
                    items:
                        [
                          'All',
                          'CT',
                          'MRI',
                          'X-ray',
                          'Ultrasound',
                          'Scout',
                          'Axial',
                          'T1',
                          'T2',
                        ].map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(type),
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
                    _filterInstances();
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

  Widget _buildStatusBadge(int? converted) {
    final colorScheme = Theme.of(context).colorScheme;
    final isAvailable = converted == 1;

    return Flexible(
      child: Container(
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
                isAvailable ? 'Converted' : 'Raw',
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

  Widget _buildSeriesIcon(String? seriesDescription) {
    IconData iconData;
    Color iconColor;

    if (seriesDescription == null) {
      iconData = Icons.image;
      iconColor = Colors.grey;
    } else if (seriesDescription.toLowerCase().contains('ct') ||
        seriesDescription.toLowerCase().contains('scout')) {
      iconData = Icons.scanner;
      iconColor = Colors.blue;
    } else if (seriesDescription.toLowerCase().contains('mri') ||
        seriesDescription.toLowerCase().contains('t1') ||
        seriesDescription.toLowerCase().contains('t2')) {
      iconData = Icons.psychology;
      iconColor = Colors.purple;
    } else if (seriesDescription.toLowerCase().contains('x-ray') ||
        seriesDescription.toLowerCase().contains('xr')) {
      iconData = Icons.broken_image;
      iconColor = Colors.orange;
    } else if (seriesDescription.toLowerCase().contains('ultrasound') ||
        seriesDescription.toLowerCase().contains('us')) {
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
                      Icons.image_outlined,
                      size: 40,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Data Instances',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kelola data instance gambar medis',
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
                              hintText: 'Cari instance...',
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
                                        _filterInstances();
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

                  // Instances Table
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
                                  'SOP UID',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Series',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Instance #',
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
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Actions',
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
                        Container(
                          height: 400,
                          child: _isLoading
                              ? Center(child: CircularProgressIndicator())
                              : _errorMessage != null
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                              : _filteredInstances.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.search_off,
                                        size: 48,
                                        color: colorScheme.onSurface.withValues(
                                          alpha: 0.5,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Tidak ada data instance ditemukan',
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
                                  itemCount: _filteredInstances.length,
                                  itemBuilder: (context, index) {
                                    final instance = _filteredInstances[index];
                                    return Container(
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
                                            flex: 1,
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
                                              instance.sopInstanceUid ?? 'N/A',
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: const TextStyle(
                                                fontSize: 10,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Row(
                                              children: [
                                                _buildSeriesIcon(
                                                  instance
                                                      .series
                                                      ?.seriesDescription,
                                                ),
                                                SizedBox(width: 4),
                                                Expanded(
                                                  child: Text(
                                                    instance
                                                            .series
                                                            ?.seriesDescription ??
                                                        'N/A',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 10,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Text(
                                              instance.instanceNumber
                                                      ?.toString() ??
                                                  'N/A',
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: _buildStatusBadge(
                                              instance.converted,
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: IconButton(
                                              onPressed:
                                                  (instance.filePath != null &&
                                                      instance
                                                          .filePath!
                                                          .isNotEmpty)
                                                  ? () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (_) =>
                                                              ImagingScreen(
                                                                instance:
                                                                    instance,
                                                              ),
                                                        ),
                                                      );
                                                    }
                                                  : null,
                                              icon: Icon(
                                                (instance.filePath != null &&
                                                        instance
                                                            .filePath!
                                                            .isNotEmpty)
                                                    ? Icons.visibility
                                                    : Icons.visibility_off,
                                                size: 20,
                                              ),
                                              tooltip:
                                                  (instance.filePath != null &&
                                                      instance
                                                          .filePath!
                                                          .isNotEmpty)
                                                  ? 'View medical image'
                                                  : 'Image not available',
                                              constraints: const BoxConstraints(
                                                minWidth: 40,
                                                minHeight: 40,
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
