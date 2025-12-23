import 'dart:convert';

class Study {
  int? id;
  String? studyDescription;

  Study({this.id, this.studyDescription});

  factory Study.fromJson(Map<String, dynamic> map) {
    return Study(id: map["id"], studyDescription: map["study_description"]);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "study_description": studyDescription};
  }
}

class SeriesModel {
  int? id;
  int? studyId;
  String? seriesInstanceUid;
  int? seriesNumber;
  String? frameOfReferenceUid;
  String? modality;
  String? seriesDescription;
  String? bodyPartExamined;
  String? laterality;
  String? manufacturer;
  String? manufacturerModelName;
  String? stationName;
  String? protocolName;
  String? performedProcedureStepDescription;
  String? seriesDate;
  String? seriesTime;
  int? instanceCount;
  int? isMultiframe;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Study? study;

  SeriesModel({
    this.id,
    this.studyId,
    this.seriesInstanceUid,
    this.seriesNumber,
    this.frameOfReferenceUid,
    this.modality,
    this.seriesDescription,
    this.bodyPartExamined,
    this.laterality,
    this.manufacturer,
    this.manufacturerModelName,
    this.stationName,
    this.protocolName,
    this.performedProcedureStepDescription,
    this.seriesDate,
    this.seriesTime,
    this.instanceCount,
    this.isMultiframe,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.study,
  });

  factory SeriesModel.fromJson(Map<String, dynamic> map) {
    return SeriesModel(
      id: map["id"],
      studyId: map["study_id"],
      seriesInstanceUid: map["series_instance_uid"],
      seriesNumber: map["series_number"],
      frameOfReferenceUid: map["frame_of_reference_uid"],
      modality: map["modality"],
      seriesDescription: map["series_description"],
      bodyPartExamined: map["body_part_examined"],
      laterality: map["laterality"],
      manufacturer: map["manufacturer"],
      manufacturerModelName: map["manufacturer_model_name"],
      stationName: map["station_name"],
      protocolName: map["protocol_name"],
      performedProcedureStepDescription:
          map["performed_procedure_step_description"],
      seriesDate: map["series_date"],
      seriesTime: map["series_time"],
      instanceCount: map["instance_count"],
      isMultiframe: map["is_multiframe"],
      createdAt: map["created_at"] != null
          ? DateTime.parse(map["created_at"])
          : null,
      updatedAt: map["updated_at"] != null
          ? DateTime.parse(map["updated_at"])
          : null,
      deletedAt: map["deleted_at"] != null
          ? DateTime.parse(map["deleted_at"])
          : null,
      study: map["study"] != null ? Study.fromJson(map["study"]) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "study_id": studyId,
      "series_instance_uid": seriesInstanceUid,
      "series_number": seriesNumber,
      "frame_of_reference_uid": frameOfReferenceUid,
      "modality": modality,
      "series_description": seriesDescription,
      "body_part_examined": bodyPartExamined,
      "laterality": laterality,
      "manufacturer": manufacturer,
      "manufacturer_model_name": manufacturerModelName,
      "station_name": stationName,
      "protocol_name": protocolName,
      "performed_procedure_step_description": performedProcedureStepDescription,
      "series_date": seriesDate,
      "series_time": seriesTime,
      "instance_count": instanceCount,
      "is_multiframe": isMultiframe,
      "created_at": createdAt?.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
      "deleted_at": deletedAt?.toIso8601String(),
      "study": study?.toJson(),
    };
  }

  @override
  String toString() {
    return 'SeriesModel{id: $id, studyId: $studyId, seriesInstanceUid: $seriesInstanceUid, seriesNumber: $seriesNumber, frameOfReferenceUid: $frameOfReferenceUid, modality: $modality, seriesDescription: $seriesDescription, bodyPartExamined: $bodyPartExamined, laterality: $laterality, manufacturer: $manufacturer, manufacturerModelName: $manufacturerModelName, stationName: $stationName, protocolName: $protocolName, performedProcedureStepDescription: $performedProcedureStepDescription, seriesDate: $seriesDate, seriesTime: $seriesTime, instanceCount: $instanceCount, isMultiframe: $isMultiframe, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, study: $study}';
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
