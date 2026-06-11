// To parse this JSON data, do
//
//     final submittedItinerary = submittedItineraryFromJson(jsonString);

import 'dart:convert';

SubmittedItinerary submittedItineraryFromJson(String str) => SubmittedItinerary.fromJson(json.decode(str));

String submittedItineraryToJson(SubmittedItinerary data) => json.encode(data.toJson());

class SubmittedItinerary {
  bool? success;
  String? message;
  Data? data;

  SubmittedItinerary({
    this.success,
    this.message,
    this.data,
  });

  factory SubmittedItinerary.fromJson(Map<String, dynamic>? json) => SubmittedItinerary(
    success: json?["success"],
    message: json?["message"],
    data: json?["data"] == null ? null : Data.fromJson(json?["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toMap(),
  };
}

class Data {
  School? school;
  List<SubmittedItineraryElement>? submittedItineraries;

  Data({
    this.school,
    this.submittedItineraries,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    school: json["school"] == null ? null : School.fromJson(json["school"]),
    submittedItineraries: json["submitted_itineraries"] == null ? [] : List<SubmittedItineraryElement>.from(json["submitted_itineraries"]!.map((x) => SubmittedItineraryElement.fromJson(x))),
  );

  Map<String, dynamic> toMap() => {
    "school": school?.toMap(),
    "submitted_itineraries": submittedItineraries == null ? [] : List<dynamic>.from(submittedItineraries!.map((x) => x.toMap())),
  };
}

class School {
  int? id;
  String? name;
  String? gesCode;
  dynamic email;
  dynamic phoneNumber;
  String? description;
  int? regionId;
  int? districtId;
  int? circuitId;
  bool? hasShift;
  bool? isGalop;
  dynamic gallopStatusType;
  dynamic isRightToPlay;
  dynamic rightToPlayBenefitType;
  bool? isSpecial;
  dynamic position;
  int? creatorId;
  bool? isWashBeneficiary;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  School({
    this.id,
    this.name,
    this.gesCode,
    this.email,
    this.phoneNumber,
    this.description,
    this.regionId,
    this.districtId,
    this.circuitId,
    this.hasShift,
    this.isGalop,
    this.gallopStatusType,
    this.isRightToPlay,
    this.rightToPlayBenefitType,
    this.isSpecial,
    this.position,
    this.creatorId,
    this.isWashBeneficiary,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory School.fromJson(Map<String, dynamic>? json) => School(
    id: json?["id"],
    name: json?["name"],
    gesCode: json?["ges_code"],
    email: json?["email"],
    phoneNumber: json?["phone_number"],
    description: json?["description"],
    regionId: json?["region_id"],
    districtId: json?["district_id"],
    circuitId: json?["circuit_id"],
    hasShift: json?["has_shift"],
    isGalop: json?["is_galop"],
    gallopStatusType: json?["gallop_status_type"],
    isRightToPlay: json?["is_right_to_play"],
    rightToPlayBenefitType: json?["right_to_play_benefit_type"],
    isSpecial: json?["is_special"],
    position: json?["position"],
    creatorId: json?["creator_id"],
    isWashBeneficiary: json?["isWashBeneficiary"],
    deletedAt: json?["deleted_at"],
    createdAt: json?["created_at"] == null ? null : DateTime.parse(json?["created_at"]),
    updatedAt: json?["updated_at"] == null ? null : DateTime.parse(json?["updated_at"]),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "ges_code": gesCode,
    "email": email,
    "phone_number": phoneNumber,
    "description": description,
    "region_id": regionId,
    "district_id": districtId,
    "circuit_id": circuitId,
    "has_shift": hasShift,
    "is_galop": isGalop,
    "gallop_status_type": gallopStatusType,
    "is_right_to_play": isRightToPlay,
    "right_to_play_benefit_type": rightToPlayBenefitType,
    "is_special": isSpecial,
    "position": position,
    "creator_id": creatorId,
    "isWashBeneficiary": isWashBeneficiary,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class SubmittedItineraryElement {
  int? id;
  String? title;
  String? type;
  String? target;
  String? year;
  DateTime? fromDate;
  DateTime? untilDate;
  String? submissionCode;
  bool? isValid;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  SubmittedItineraryElement({
    this.id,
    this.title,
    this.type,
    this.target,
    this.year,
    this.fromDate,
    this.untilDate,
    this.submissionCode,
    this.isValid,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory SubmittedItineraryElement.fromJson(Map<String, dynamic> json) => SubmittedItineraryElement(
    id: json["id"],
    title: json["title"],
    type: json["type"],
    target: json["target"],
    year: json["year"],
    fromDate: json["from_date"] == null ? null : DateTime.parse(json["from_date"]),
    untilDate: json["until_date"] == null ? null : DateTime.parse(json["until_date"]),
    submissionCode: json["submission_code"],
    isValid: json["is_valid"],
    deletedAt: json["deleted_at"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "type": type,
    "target": target,
    "year": year,
    "from_date": fromDate?.toIso8601String(),
    "until_date": untilDate?.toIso8601String(),
    "submission_code": submissionCode,
    "is_valid": isValid,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
