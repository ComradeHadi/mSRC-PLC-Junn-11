class PregnancyTrackerQuestionsResponseModel {
  final List<PregnancyTrackerQuestionsResponseDatum>? data;
  final QuestionTypes? questionTypes;

  PregnancyTrackerQuestionsResponseModel({
    this.data,
    this.questionTypes,
  });

  factory PregnancyTrackerQuestionsResponseModel.fromJson(Map<String, dynamic> json) => PregnancyTrackerQuestionsResponseModel(
    data: json["data"] == null ? [] : List<PregnancyTrackerQuestionsResponseDatum>.from(json["data"]!.map((x) => PregnancyTrackerQuestionsResponseDatum.fromJson(x))),
    questionTypes: json["question_types"] == null ? null : QuestionTypes.fromJson(json["question_types"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "question_types": questionTypes?.toJson(),
  };
}

class PregnancyTrackerQuestionsResponseDatum {
  final int? id;
  final String? code;
  final List<String>? thematicAreas;
  final String? question;
  final String? objective;
  final String? indicator;
  final List<ClassLevel>? classLevels;
  final List<Frequency>? frequency;
  final String? questionType;
  final List<String>? options;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  PregnancyTrackerQuestionsResponseDatum({
    this.id,
    this.code,
    this.thematicAreas,
    this.question,
    this.objective,
    this.indicator,
    this.classLevels,
    this.frequency,
    this.questionType,
    this.options,
    this.createdAt,
    this.updatedAt,
  });

  factory PregnancyTrackerQuestionsResponseDatum.fromJson(Map<String, dynamic> json) => PregnancyTrackerQuestionsResponseDatum(
    id: json["id"],
    code: json["code"],
    thematicAreas: json["thematic_areas"] == null ? [] : List<String>.from(json["thematic_areas"]!.map((x) => x)),
    question: json["question"],
    objective: json["objective"],
    indicator: json["indicator"],
    classLevels: json["class_levels"] == null ? [] : List<ClassLevel>.from(json["class_levels"]!.map((x) => classLevelValues.map[x]!)),
    frequency: json["frequency"] == null ? [] : List<Frequency>.from(json["frequency"]!.map((x) => frequencyValues.map[x]!)),
    questionType: json["question_type"],
    options: json["options"] == null ? [] : List<String>.from(json["options"]!.map((x) => x)),
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "code": code,
    "thematic_areas": thematicAreas == null ? [] : List<dynamic>.from(thematicAreas!.map((x) => x)),
    "question": question,
    "objective": objective,
    "indicator": indicator,
    "class_levels": classLevels == null ? [] : List<dynamic>.from(classLevels!.map((x) => classLevelValues.reverse[x])),
    "frequency": frequency == null ? [] : List<dynamic>.from(frequency!.map((x) => frequencyValues.reverse[x])),
    "question_type": questionType,
    "options": options == null ? [] : List<dynamic>.from(options!.map((x) => x)),
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

enum ClassLevel {
  JHS,
  PRIMARY,
  SHS,
  TVET
}

final classLevelValues = EnumValues({
  "jhs": ClassLevel.JHS,
  "primary": ClassLevel.PRIMARY,
  "shs": ClassLevel.SHS,
  "tvet": ClassLevel.TVET
});

enum Frequency {
  TERMLY,
  WEEKLY
}

final frequencyValues = EnumValues({
  "termly": Frequency.TERMLY,
  "weekly": Frequency.WEEKLY
});

class QuestionTypes {
  final String? openEndedNumeric;
  final String? openEndedText;
  final String? closeEndedSingleChoice;
  final String? closeEndedMultipleChoice;

  QuestionTypes({
    this.openEndedNumeric,
    this.openEndedText,
    this.closeEndedSingleChoice,
    this.closeEndedMultipleChoice,
  });

  factory QuestionTypes.fromJson(Map<String, dynamic> json) => QuestionTypes(
    openEndedNumeric: json["open_ended_numeric"],
    openEndedText: json["open_ended_text"],
    closeEndedSingleChoice: json["close_ended_single_choice"],
    closeEndedMultipleChoice: json["close_ended_multiple_choice"],
  );

  Map<String, dynamic> toJson() => {
    "open_ended_numeric": openEndedNumeric,
    "open_ended_text": openEndedText,
    "close_ended_single_choice": closeEndedSingleChoice,
    "close_ended_multiple_choice": closeEndedMultipleChoice,
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
