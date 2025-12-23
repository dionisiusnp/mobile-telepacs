import 'dart:convert';

class Series {
  int? id;
  int? seriesNumber;
  String? seriesDescription;

  Series({this.id, this.seriesNumber, this.seriesDescription});

  factory Series.fromJson(Map<String, dynamic> map) {
    return Series(
      id: map["id"],
      seriesNumber: map["series_number"],
      seriesDescription: map["series_description"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "series_number": seriesNumber,
      "series_description": seriesDescription,
    };
  }
}

class InstancesModel {
  int? id;
  int? seriesId;
  String? sopInstanceUid;
  String? sopClassUid;
  int? instanceNumber;
  String? frameOfReferenceUid;

  String? imagePositionPatient;
  String? imageOrientationPatient;
  String? sliceLocation;
  String? pixelSpacing;
  double? sliceThickness;

  int? rows;
  int? columns;
  int? samplesPerPixel;
  int? numberOfFrames;
  int? isMultiframe;
  int? bitsAllocated;
  int? bitsStored;
  int? highBit;
  String? photometricInterpretation;
  String? imageType;

  String? filePath;
  int? isFolder;
  String? metadata;

  int? converted;
  String? convertedPath;
  int? compressionRatio;

  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  Series? series;

  InstancesModel({
    this.id,
    this.seriesId,
    this.sopInstanceUid,
    this.sopClassUid,
    this.instanceNumber,
    this.frameOfReferenceUid,

    this.imagePositionPatient,
    this.imageOrientationPatient,
    this.sliceLocation,
    this.pixelSpacing,
    this.sliceThickness,

    this.rows,
    this.columns,
    this.samplesPerPixel,
    this.numberOfFrames,
    this.isMultiframe,
    this.bitsAllocated,
    this.bitsStored,
    this.highBit,
    this.photometricInterpretation,
    this.imageType,

    this.filePath,
    this.isFolder,
    this.metadata,

    this.converted,
    this.convertedPath,
    this.compressionRatio,

    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.series,
  });

  factory InstancesModel.fromJson(Map<String, dynamic> map) {
    return InstancesModel(
      id: map["id"],
      seriesId: map["series_id"],
      sopInstanceUid: map["sop_instance_uid"],
      sopClassUid: map["sop_class_uid"],
      instanceNumber: map["instance_number"],
      frameOfReferenceUid: map["frame_of_reference_uid"],

      imagePositionPatient: map["image_position_patient"],
      imageOrientationPatient: map["image_orientation_patient"],
      sliceLocation: map["slice_location"],
      pixelSpacing: map["pixel_spacing"],
      sliceThickness: map["slice_thickness"]?.toDouble(),

      rows: map["rows"],
      columns: map["columns"],
      samplesPerPixel: map["samples_per_pixel"],
      numberOfFrames: map["number_of_frames"],
      isMultiframe: map["is_multiframe"],
      bitsAllocated: map["bits_allocated"],
      bitsStored: map["bits_stored"],
      highBit: map["high_bit"],
      photometricInterpretation: map["photometric_interpretation"],
      imageType: map["image_type"],

      filePath: map["file_path"],
      isFolder: map["is_folder"],
      metadata: map["metadata"],

      converted: map["converted"],
      convertedPath: map["converted_path"],
      compressionRatio: map["compression_ratio"],

      createdAt: map["created_at"] != null
          ? DateTime.parse(map["created_at"])
          : null,
      updatedAt: map["updated_at"] != null
          ? DateTime.parse(map["updated_at"])
          : null,
      deletedAt: map["deleted_at"] != null
          ? DateTime.parse(map["deleted_at"])
          : null,
      series: map["series"] != null ? Series.fromJson(map["series"]) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "series_id": seriesId,
      "sop_instance_uid": sopInstanceUid,
      "sop_class_uid": sopClassUid,
      "instance_number": instanceNumber,
      "frame_of_reference_uid": frameOfReferenceUid,

      "image_position_patient": imagePositionPatient,
      "image_orientation_patient": imageOrientationPatient,
      "slice_location": sliceLocation,
      "pixel_spacing": pixelSpacing,
      "slice_thickness": sliceThickness,

      "rows": rows,
      "columns": columns,
      "samples_per_pixel": samplesPerPixel,
      "number_of_frames": numberOfFrames,
      "is_multiframe": isMultiframe,

      "bits_allocated": bitsAllocated,
      "bits_stored": bitsStored,
      "high_bit": highBit,
      "photometric_interpretation": photometricInterpretation,
      "image_type": imageType,

      "file_path": filePath,
      "is_folder": isFolder,
      "metadata": metadata,

      "converted": converted,
      "converted_path": convertedPath,
      "compression_ratio": compressionRatio,

      "created_at": createdAt?.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
      "deleted_at": deletedAt?.toIso8601String(),
      "series": series?.toJson(),
    };
  }

  @override
  String toString() {
    return 'InstancesModel{'
        'id: $id, '
        'seriesId: $seriesId, '
        'sopInstanceUid: $sopInstanceUid, '
        'sopClassUid: $sopClassUid, '
        'instanceNumber: $instanceNumber, '
        'frameOfReferenceUid: $frameOfReferenceUid, '
        'imagePositionPatient: $imagePositionPatient, '
        'imageOrientationPatient: $imageOrientationPatient, '
        'sliceLocation: $sliceLocation, '
        'pixelSpacing: $pixelSpacing, '
        'sliceThickness: $sliceThickness, '
        'rows: $rows, '
        'columns: $columns, '
        'samplesPerPixel: $samplesPerPixel, '
        'numberOfFrames: $numberOfFrames, '
        'isMultiframe: $isMultiframe, '
        'bitsAllocated: $bitsAllocated, '
        'bitsStored: $bitsStored, '
        'highBit: $highBit, '
        'photometricInterpretation: $photometricInterpretation, '
        'imageType: $imageType, '
        'filePath: $filePath, '
        'isFolder: $isFolder, '
        'metadata: $metadata, '
        'converted: $converted, '
        'convertedPath: $convertedPath, '
        'compressionRatio: $compressionRatio, '
        'createdAt: $createdAt, '
        'updatedAt: $updatedAt, '
        'deletedAt: $deletedAt, '
        'series: $series'
        '}';
  }
}

List<InstancesModel> UserFromJson(String jsonData) {
  final data = json.decode(jsonData);
  return List<InstancesModel>.from(
    (data as List).map((item) => InstancesModel.fromJson(item)),
  );
}

String userToJson(InstancesModel data) {
  final jsonData = data.toJson();
  return json.encode(jsonData);
}
