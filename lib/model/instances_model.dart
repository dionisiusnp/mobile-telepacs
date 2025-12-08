import 'dart:convert';
import 'dart:ffi';
import 'dart:ui';

class InstancesModel {
  int? id;
  String? series_id;
  String? sop_instance_uid;
  String? sop_class_uid;
  int? instance_number;
  String? frame_of_reference_uid;

  String? image_position_patient;
  String? image_orientation_patient;
  String? slice_location;
  String? pixel_spacing;
  Float? slice_thickness;

  int? rows;
  int? columns;
  int? samples_per_pixel;
  int? number_of_frames;
  String? is_multiframe;
  int? bits_allocated;
  int? bits_stored;
  int? high_bit;
  String? photometric_interpretation;
  String? image_type;

  String? file_path;
  String? is_folder;
  String? metadata;

  String? converted;
  String? converted_path;
  int? compression_ratio;

  DateTime? created_at;
  DateTime? updated_at;
  DateTime? deleted_at;

  InstancesModel({
    this.id,
    this.series_id,
    this.sop_instance_uid,
    this.sop_class_uid,
    this.instance_number,
    this.frame_of_reference_uid,

    this.image_position_patient,
    this.image_orientation_patient,
    this.slice_location,
    this.pixel_spacing,
    this.slice_thickness,

    this.rows,
    this.columns,
    this.samples_per_pixel,
    this.number_of_frames,
    this.is_multiframe,
    this.bits_allocated,
    this.bits_stored,
    this.high_bit,
    this.photometric_interpretation,
    this.image_type,

    this.file_path,
    this.is_folder,
    this.metadata,

    this.converted,
    this.converted_path,
    this.compression_ratio,

    this.created_at,
    this.updated_at,
    this.deleted_at,
  });
  factory InstancesModel.fromJson(Map<String, dynamic> map) {
    return InstancesModel(
      id: map["id"],
      series_id: map["series_id"],
      sop_instance_uid: map["sop_instance_uid"],
      sop_class_uid: map["sop_class_uid"],
      instance_number: map["instance_number"],
      frame_of_reference_uid: map["frame_of_reference_uid"],

      image_position_patient: map["image_position_patient"],
      image_orientation_patient: map["manufacturer_model_name"],
      slice_location: map["slice_location"],
      pixel_spacing: map["pixel_spacing"],
      slice_thickness: map["slice_thickness"],

      rows: map["rows"],
      columns: map["columns"],
      samples_per_pixel: map["samples_per_pixel"],
      number_of_frames: map["number_of_frames"],
      is_multiframe: map["is_multiframe"],
      bits_allocated: map["bits_allocated"],
      bits_stored: map["bits_stored"],
      high_bit: map["high_bit"],
      photometric_interpretation: map["photometric_interpretation"],
      image_type: map["image_type"],

      file_path: map["file_path"],
      is_folder: map["is_folder"],
      metadata: map["metadata"],

      converted: map["converted"],
      converted_path: map["converted_path"],
      compression_ratio: map["compression_ratio"],

      created_at: DateTime.parse(map["created_at"]),
      updated_at: DateTime.parse(map["updated_at"]),
      deleted_at: DateTime.parse(map["deleted_at"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "series_id": series_id,
      "sop_instance_uid": sop_instance_uid,
      "sop_class_uid": sop_class_uid,
      "instance_number": instance_number,
      "frame_of_reference_uid": frame_of_reference_uid,

      "image_position_patient": image_position_patient,
      "image_orientation_patient": image_orientation_patient,
      "slice_location": slice_location,
      "pixel_spacing": pixel_spacing,
      "slice_thickness": slice_thickness,

      "rows": rows,
      "columns": columns,
      "samples_per_pixel": samples_per_pixel,
      "number_of_frames": number_of_frames,
      "is_multiframe": is_multiframe,

      "bits_allocated": bits_allocated,
      "bits_stored": bits_stored,
      "high_bit": high_bit,
      "photometric_interpretation": photometric_interpretation,
      "image_type": image_type,

      "file_path": file_path,
      "is_folder": is_folder,
      "metadata": metadata,

      "converted": converted,
      "converted_path": converted_path,
      "compression_ratio": compression_ratio,

      "created_at": created_at?.toIso8601String(),
      "updated_at": updated_at?.toIso8601String(),
      "deleted_at": deleted_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'InstanceModel{'
        'id: $id, '
        'series_id: $series_id, '
        'sop_instance_uid: $sop_instance_uid, '
        'sop_class_uid: $sop_class_uid, '
        'instance_number: $instance_number, '
        'frame_of_reference_uid: $frame_of_reference_uid, '
        'image_position_patient: $image_position_patient, '
        'image_orientation_patient: $image_orientation_patient, '
        'slice_location: $slice_location, '
        'pixel_spacing: $pixel_spacing, '
        'slice_thickness: $slice_thickness, '
        'rows: $rows, '
        'columns: $columns, '
        'samples_per_pixel: $samples_per_pixel, '
        'number_of_frames: $number_of_frames, '
        'is_multiframe: $is_multiframe, '
        'bits_allocated: $bits_allocated, '
        'bits_stored: $bits_stored, '
        'high_bit: $high_bit, '
        'photometric_interpretation: $photometric_interpretation, '
        'image_type: $image_type, '
        'file_path: $file_path, '
        'is_folder: $is_folder, '
        'metadata: $metadata, '
        'converted: $converted, '
        'converted_path: $converted_path, '
        'compression_ratio: $compression_ratio, '
        'created_at: $created_at, '
        'updated_at: $updated_at, '
        'deleted_at: $deleted_at'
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
