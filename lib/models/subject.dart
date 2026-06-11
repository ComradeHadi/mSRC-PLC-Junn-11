
import 'dart:convert';

class Subject {

  int id;
  String name;
  String description;

  Subject(this.id, this.name, this.description);

  factory Subject.fromJson(Map<String, dynamic> parsedJson){
    return Subject(
        parsedJson['id'],
        parsedJson['name'].toString(),
        parsedJson['description'].toString()

    );
  }

  static Map<String, dynamic> toMap(Subject subject) => {
    'id': subject.id,
    'name': subject.name,
    'description': subject.description
  };

  static String encode(List<Subject> subjectList) => json.encode(
    subjectList
        .map<Map<String, dynamic>>((subject) => Subject.toMap(subject))
        .toList(),
  );

  static List<Subject> decode(String subjectList) =>
      (json.decode(subjectList) as List<dynamic>)
          .map<Subject>((item) => Subject.fromJson(item))
          .toList();


}

