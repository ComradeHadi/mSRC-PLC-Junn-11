
import 'dart:convert';

class SchoolClass {

  int id;
  String name;
  int grade_id;

  SchoolClass(this.id, this.name, this.grade_id);

  factory SchoolClass.fromJson(Map<String, dynamic> parsedJson){
    return SchoolClass(
        parsedJson['id'],
        parsedJson['name'].toString(),
        parsedJson['grade_id']

    );
  }

  static Map<String, dynamic> toMap(SchoolClass schoolClass) => {
    'id': schoolClass.id,
    'name': schoolClass.name,
    'grade_id': schoolClass.grade_id
  };

  static String encode(List<SchoolClass> schoolClassList) => json.encode(
    schoolClassList
        .map<Map<String, dynamic>>((schoolClass) => SchoolClass.toMap(schoolClass))
        .toList(),
  );

  static List<SchoolClass> decode(String schoolClassList) =>
      (json.decode(schoolClassList) as List<dynamic>)
          .map<SchoolClass>((item) => SchoolClass.fromJson(item))
          .toList();


}

