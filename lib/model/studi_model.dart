import 'dart:convert';

class User {
  int? id;
  String? name;

  User({this.id, this.name});

  factory User.fromJson(Map<String, dynamic> map) {
    return User(id: map["id"], name: map["name"]);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class Patient {
  int? id;
  int? userId;
  String? patientId;
  String? nameDicom;
  String? otherPatientIds;
  String? otherPatientNames;
  String? address;
  String? birthDate;
  String? gender;
  String? patientComments;
  String? fhirPatientId;
  int? createdBy;
  int? updatedBy;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  User? user;

  Patient({
    this.id,
    this.userId,
    this.patientId,
    this.nameDicom,
    this.otherPatientIds,
    this.otherPatientNames,
    this.address,
    this.birthDate,
    this.gender,
    this.patientComments,
    this.fhirPatientId,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.user,
  });

  factory Patient.fromJson(Map<String, dynamic> map) {
    return Patient(
      id: map["id"],
      userId: map["user_id"],
      patientId: map["patient_id"],
      nameDicom: map["name_dicom"],
      otherPatientIds: map["other_patient_ids"],
      otherPatientNames: map["other_patient_names"],
      address: map["address"],
      birthDate: map["birth_date"],
      gender: map["gender"],
      patientComments: map["patient_comments"],
      fhirPatientId: map["fhir_patient_id"],
      createdBy: map["created_by"],
      updatedBy: map["updated_by"],
      createdAt: map["created_at"] != null
          ? DateTime.parse(map["created_at"])
          : null,
      updatedAt: map["updated_at"] != null
          ? DateTime.parse(map["updated_at"])
          : null,
      deletedAt: map["deleted_at"] != null
          ? DateTime.parse(map["deleted_at"])
          : null,
      user: map["user"] != null ? User.fromJson(map["user"]) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "user_id": userId,
      "patient_id": patientId,
      "name_dicom": nameDicom,
      "other_patient_ids": otherPatientIds,
      "other_patient_names": otherPatientNames,
      "address": address,
      "birth_date": birthDate,
      "gender": gender,
      "patient_comments": patientComments,
      "fhir_patient_id": fhirPatientId,
      "created_by": createdBy,
      "updated_by": updatedBy,
      "created_at": createdAt?.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
      "deleted_at": deletedAt?.toIso8601String(),
      "user": user?.toJson(),
    };
  }
}

class UploadedBy {
  int? id;
  String? name;

  UploadedBy({this.id, this.name});

  factory UploadedBy.fromJson(Map<String, dynamic> map) {
    return UploadedBy(id: map["id"], name: map["name"]);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class StudyModel {
  int? id;
  int? patientId;
  String? studyInstanceUid;
  String? studyId;
  String? accessionNumber;
  String? studyDescription;
  String? modality;
  String? studyDate;
  String? studyTime;
  String? referringPhysicianName;
  String? institutionName;
  String? performingPhysicianName;
  String? source;
  UploadedBy? uploadedBy;
  String? retentionUntil;
  String? retentionStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Patient? patient;

  StudyModel({
    this.id,
    this.patientId,
    this.studyInstanceUid,
    this.studyId,
    this.accessionNumber,
    this.studyDescription,
    this.modality,
    this.studyDate,
    this.studyTime,
    this.referringPhysicianName,
    this.institutionName,
    this.performingPhysicianName,
    this.source,
    this.uploadedBy,
    this.retentionUntil,
    this.retentionStatus,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.patient,
  });

  factory StudyModel.fromJson(Map<String, dynamic> map) {
    return StudyModel(
      id: map["id"],
      patientId: map["patient_id"],
      studyInstanceUid: map["study_instance_uid"],
      studyId: map["study_id"],
      accessionNumber: map["accession_number"],
      studyDescription: map["study_description"],
      modality: map["modality"],
      studyDate: map["study_date"],
      studyTime: map["study_time"],
      referringPhysicianName: map["referring_physician_name"],
      institutionName: map["institution_name"],
      performingPhysicianName: map["performing_physician_name"],
      source: map["source"],
      uploadedBy: map["uploaded_by"] != null
          ? UploadedBy.fromJson(map["uploaded_by"])
          : null,
      retentionUntil: map["retention_until"],
      retentionStatus: map["retention_status"],
      createdAt: map["created_at"] != null
          ? DateTime.parse(map["created_at"])
          : null,
      updatedAt: map["updated_at"] != null
          ? DateTime.parse(map["updated_at"])
          : null,
      deletedAt: map["deleted_at"] != null
          ? DateTime.parse(map["deleted_at"])
          : null,
      patient: map["patient"] != null ? Patient.fromJson(map["patient"]) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "patient_id": patientId,
      "study_instance_uid": studyInstanceUid,
      "study_id": studyId,
      "accession_number": accessionNumber,
      "study_description": studyDescription,
      "modality": modality,
      "study_date": studyDate,
      "study_time": studyTime,
      "referring_physician_name": referringPhysicianName,
      "institution_name": institutionName,
      "performing_physician_name": performingPhysicianName,
      "source": source,
      "uploaded_by": uploadedBy?.toJson(),
      "retention_until": retentionUntil,
      "retention_status": retentionStatus,
      "created_at": createdAt?.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
      "deleted_at": deletedAt?.toIso8601String(),
      "patient": patient?.toJson(),
    };
  }

  @override
  String toString() {
    return 'StudyModel{id: $id, patientId: $patientId, studyInstanceUid: $studyInstanceUid, studyId: $studyId, accessionNumber: $accessionNumber, studyDescription: $studyDescription, modality: $modality, studyDate: $studyDate, studyTime: $studyTime, referringPhysicianName: $referringPhysicianName, institutionName: $institutionName, performingPhysicianName: $performingPhysicianName, source: $source, uploadedBy: $uploadedBy, retentionUntil: $retentionUntil, retentionStatus: $retentionStatus, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, patient: $patient}';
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
