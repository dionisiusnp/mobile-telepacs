import 'dart:convert';

import 'package:flutter/material.dart';

class pasienmodel {
  int? id;
  String? id_patient;
  String? name_dicom;
  String? other_patients_id;
  String? other_patients_names;
  Text? address;
  DateTime? birth_date;
  Enum? gender;
  Text? patient_comments;
  String? fhir_patient_id;
  DateTime? created_at;
  DateTime? updated_at;
  DateTime? deleted_at;

  pasienmodel({
    this.id,
    this.id_patient,
    this.name_dicom,
    this.other_patients_id,
    this.other_patients_names,
    this.address,
    this.birth_date,
    this.gender,
    this.patient_comments,
    this.fhir_patient_id,
    this.created_at,
    this.updated_at,
    this.deleted_at,
  });
  factory pasienmodel.fromJson(Map<String, dynamic> map) {
    return pasienmodel(
      id: map["id"],
      id_patient: map["id_patient"],
      name_dicom: map["name_dicom"],
      other_patients_id: map["other_patients_id"],
      other_patients_names: map["other_patients_names"],
      address: map["address"],
      birth_date: map["birth_date"],
      gender: map["gender"],
      patient_comments: map["patient_comments"],
      fhir_patient_id: map["fhir_patient_id"],
      created_at: DateTime.parse(map["created_at"]),
      updated_at: DateTime.parse(map["update_at"]),
      deleted_at: DateTime.parse(map["deleted_at"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "id_patient": id_patient,
      "name_dicom": name_dicom,
      "othher_patients_id": other_patients_id,
      "other_patients_names": other_patients_names,
      "address": address,
      "birth_date": birth_date,
      "gender": gender,
      "patient_comments": patient_comments,
      "fhir_patient_id": fhir_patient_id,
      "created_at": created_at?.toIso8601String(),
      "updated_at": updated_at?.toIso8601String(),
      "deleted_at": deleted_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'pasienmodel{id: $id, id: $id_patient, name: $name_dicom, other_patients_id: $other_patients_id, other_patients_names: $other_patients_names, address: $address, birth_date: $birth_date, gender: $gender, patient_comments: $patient_comments,fhir_patient_id: $fhir_patient_id , created_at: $created_at, updated_at: $updated_at ,deleted_at: $deleted_at}';
  }
}

List<pasienmodel> UserFromJson(String jsonData) {
  final data = json.decode(jsonData);
  return List<pasienmodel>.from(
    (data as List).map((item) => pasienmodel.fromJson(item)),
  );
}

String userToJson(pasienmodel data) {
  final jsonData = data.toJson();
  return json.encode(jsonData);
}
