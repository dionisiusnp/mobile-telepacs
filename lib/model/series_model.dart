import 'dart:convert';

class SeriesModel {
  int? id;
  String? study_id;
  String? series_instance_uid;
  int? series_number;
  String? frame_of_reference_uid;
  String? modality;
  String? series_description;
  String? body_part_examined;
  String? laterality;
  String? manufacturer;
  String? manufacturer_model_name;
  String? station_name;
  String? protocol_name;
  DateTime? performed_procedure_step_description;
  DateTime? series_date;
  DateTime? series_time;
  int? instance_count;
  int?
  is_multiframe; //aslinya boolean tp katanya di rubah jadi int aja karena hasilnya 0 klau ga 1//
  DateTime? created_at;
  DateTime? updated_at;
  DateTime? deleted_at;

  SeriesModel({
    this.id,
    this.study_id,
    this.series_instance_uid,
    this.frame_of_reference_uid,
    this.modality,
    this.series_description,
    this.body_part_examined,
    this.laterality,
    this.manufacturer,
    this.manufacturer_model_name,
    this.station_name,
    this.protocol_name,
    this.performed_procedure_step_description,
    this.series_date,
    this.series_time,
    this.instance_count,
    this.is_multiframe,
    this.created_at,
    this.updated_at,
    this.deleted_at,
  });
  factory SeriesModel.fromJson(Map<String, dynamic> map) {
    return SeriesModel(
      id: map["id"],
      study_id: map["study_id"],
      series_instance_uid: map["series_instance_uid"],
      frame_of_reference_uid: map["frame_of_reference_uid"],
      body_part_examined: map["body_part_examined"],
      laterality: map["laterality"],
      manufacturer: map["manufacturer"],
      manufacturer_model_name: map["manufacturer_model_name"],
      station_name: map["station_name"],
      protocol_name: map["protocol_name"],
      performed_procedure_step_description:
          map["performed_procedure_step_description"],
      series_date: DateTime.parse(map["series_date"]),
      series_time: DateTime.parse(map["series_time"]),
      instance_count: map["instance_count"],
      is_multiframe: map["is_multiframe"],
      created_at: DateTime.parse(map["created_at"]),
      updated_at: DateTime.parse(map["updated_at"]),
      deleted_at: DateTime.parse(map["deleted_at"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "study_id": study_id,
      "series_instance_uid": series_instance_uid,
      "frame_of_reference_uid": frame_of_reference_uid,
      "body_part_examined": body_part_examined,
      "laterality": laterality,
      "manufacturer": manufacturer,
      "manufacturer_model_name": manufacturer_model_name,
      "station_name": station_name,
      "protocol_name": protocol_name,
      "performed_procedure_step_description":
          performed_procedure_step_description,
      "series_date": series_date?.toIso8601String(),
      "series_time": series_time?.toIso8601String(),
      "instance_count": instance_count,
      "is_multiframe": is_multiframe,
      "created_at": created_at?.toIso8601String(),
      "updated_at": updated_at?.toIso8601String(),
      "deleted_at": deleted_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'SeriesModel{id: $id, study_id: $study_id, series_instance_uid: $series_instance_uid, frame_of_reference_uid: $frame_of_reference_uid, body_part_examined: $body_part_examined, laterality: $laterality, manufacturer: $manufacturer, manufacturer_model_name: $manufacturer_model_name, station_name: $station_name,protocol_name: $protocol_name , performed_procedure_step_description: $performed_procedure_step_description, series_date: $series_date, series_time: $series_time, instance_count: $instance_count,"is_multiframe": $is_multiframe,created_at: $created_at, updated_at: $updated_at, deleted_at: $deleted_at}';
  }
}

List<SeriesModel> UserFromJson(String jsonData) {
  final data = json.decode(jsonData);
  return List<SeriesModel>.from(
    (data as List).map((item) => SeriesModel.fromJson(item)),
  );
}

String userToJson(SeriesModel data) {
  final jsonData = data.toJson();
  return json.encode(jsonData);
}
