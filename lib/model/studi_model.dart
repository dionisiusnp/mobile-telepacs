import 'dart:convert';

class StudyModel {
  String? patient_id;
  String? study_patiens_uid;
  String? study_id;
  String? accession_number;
  String? study_description;
  String? modality;
  DateTime? study_date;
  DateTime? study_time;
  String? referring_physician_name;
  String? institution_name;
  String? performing_physician_name;
  DateTime? created_at;
  DateTime? updated_at;
  DateTime? deleted_at;

  String? source;

  DateTime? retention_until;
  Enum? retention_status;

  StudyModel({
    this.patient_id,
    this.study_patiens_uid,
    this.study_id,
    this.accession_number,
    this.study_description,
    this.modality,
    this.study_date,
    this.study_time,
    this.referring_physician_name,
    this.institution_name,
    this.performing_physician_name,
    this.source,
    this.retention_until,
    this.retention_status,
    this.created_at,
    this.updated_at,
    this.deleted_at,
  });
  factory StudyModel.fromJson(Map<String, dynamic> map) {
    return StudyModel(
      patient_id: map["patient_id"],
      study_patiens_uid: map["study_patiens_uid"],
      study_id: map["study_id"],
      accession_number: map["accession_number"],
      study_description: map["study_description"],
      modality: map["modality"],
      study_date: DateTime.parse(map["study_date"]),
      study_time: DateTime.parse(map["study_time"]),
      referring_physician_name: map["referring_physician_name"],
      institution_name: map["institution_name"],
      source: map["source"],
      retention_until: DateTime.parse(map["retention_until"]),
      retention_status: map["retention_status"],
      created_at: DateTime.parse(map["created_at"]),
      updated_at: DateTime.parse(map["updated_at"]),
      deleted_at: DateTime.parse(map["deleted_at"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "patient_id": patient_id,
      "study_patiens_uid": study_patiens_uid,
      "study_id": study_id,
      "accession_number": accession_number,
      "study_description": study_description,
      "modality": modality,
      "study_date": study_date?.toIso8601String(),
      "study_time": study_time?.toIso8601String(),
      "referring_physician_name": referring_physician_name,
      "institution_name": institution_name,
      "source": source,
      "retention_until": retention_until?.toIso8601String(),
      "retention_status": retention_status,
      "created_at": created_at?.toIso8601String(),
      "updated_at": updated_at?.toIso8601String(),
      "deleted_at": deleted_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'StudiModel{patient_id: $patient_id, study_patiens_uid: $study_patiens_uid, study_id: $study_id, accession_number: $accession_number, study_description: $study_description, modality: $modality, study_date: $study_date, study_time: $study_time, referring_physician_name: $referring_physician_name,institution_name: $institution_name , source: $source, retention_until: $retention_until, retention_status: $retention_status, created_at: $created_at, updated_at: $updated_at, deleted_at: $deleted_at }';
  }
}

List<StudyModel> UserFromJson(String jsonData) {
  final data = json.decode(jsonData);
  return List<StudyModel>.from(
    (data as List).map((item) => StudyModel.fromJson(item)),
  );
}

String userToJson(StudyModel data) {
  final jsonData = data.toJson();
  return json.encode(jsonData);
}
