import 'dart:convert';

class School {
  int id;
  String name;
  String description;
  String region_id;
  String circuit_id;
  String position;
  String ges_code;
  String creator_id;
  String submission_code;

  School(
    this.id,
    this.name,
    this.description,
    this.region_id,
    this.circuit_id,
    this.position,
    this.ges_code,
    this.creator_id,
    this.submission_code,
  );

  factory School.fromJson(Map<String, dynamic> parsedJson) {
    return School(
      parsedJson['id'],
      parsedJson['name'].toString(),
      parsedJson['description'].toString(),
      parsedJson['region_id'].toString(),
      parsedJson['circuit_id'].toString(),
      parsedJson['position'].toString(),
      parsedJson['ges_code'].toString(),
      parsedJson['creator_id'].toString(),
      parsedJson['submission_code'].toString(),
    );
  }

  static List<School> decode(String schoolList) =>
      (json.decode(schoolList) as List<dynamic>)
          .map<School>((item) => School.fromJson(item))
          .toList();
}
