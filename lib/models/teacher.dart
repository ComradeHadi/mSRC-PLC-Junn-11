import 'dart:convert';

class Teacher {
  int? id;
  String? status;
  String? first_name;
  String? last_name;
  String? other_names;
  String? gender;
  String? email;
  String? phone_number;
  String? staff_number;
  String? rank;
  String? academic_qualification;
  String? professional_qualification;
  String? birth_date;
  String? avatar;
  String? qualification;
  int? current_school_id;
  String? year_posted_to_school;

  Teacher(
    this.id,
    this.first_name,
    this.status,
    this.last_name,
    this.other_names,
    this.gender,
    this.email,
    this.phone_number,
    this.staff_number,
    this.rank,
    this.academic_qualification,
    this.professional_qualification,
    this.birth_date,
    this.avatar,
    this.qualification,
    this.current_school_id,
    this.year_posted_to_school,
  );

  factory Teacher.fromJson(Map<String, dynamic>? parsedJson) {
    return Teacher(
      parsedJson?["id"],
      parsedJson?["first_name"],
      parsedJson?["status"],
      parsedJson?["last_name"],
      parsedJson?["other_names"],
      parsedJson?["gender"],
      parsedJson?["email"],
      parsedJson?["phone_number"],
      parsedJson?["staff_number"],
      parsedJson?["rank"],
      parsedJson?["academic_qualification"],
      parsedJson?["professional_qualification"],
      parsedJson?["birth_date"],
      parsedJson?["avatar"],
      parsedJson?["qualification"],
      parsedJson?["current_school_id"],
      parsedJson?["year_posted_to_school"],
    );
  }

  static Map<String, dynamic> toMap(Teacher teacher) => {
        "id": teacher.id,
        "status": teacher.status,
        "first_name": teacher.first_name,
        "last_name": teacher.last_name,
        "other_names": teacher.other_names,
        "gender": teacher.gender,
        "email": teacher.email,
        "phone_number": teacher.phone_number,
        "staff_number": teacher.staff_number,
        "rank": teacher.rank,
        "academic_qualification": teacher.academic_qualification,
        "professional_qualification": teacher.professional_qualification,
        "birth_date": teacher.birth_date,
        "avatar": teacher.avatar,
        "qualification": teacher.qualification,
        "current_school_id": teacher.current_school_id,
        "year_posted_to_school": teacher.year_posted_to_school
      };

  static String encode(List<Teacher>? teacherList) => json.encode(
        teacherList
            ?.map<Map<String, dynamic>>((teacher) => Teacher.toMap(teacher))
            .toList(),
      );

  static List<Teacher> decode(String teacherList) =>
      (json.decode(teacherList) as List<dynamic>)
          .map<Teacher>((item) => Teacher.fromJson(item))
          .toList();
}
