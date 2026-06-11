// To parse this JSON data, do
//
//     final itinerariesDue = itinerariesDueFromJson(jsonString);

import 'dart:convert';

ItinerariesDue itinerariesDueFromJson(String str) =>
    ItinerariesDue.fromJson(json.decode(str));

String itinerariesDuetoMap(ItinerariesDue data) => json.encode(data.toMap());

class ItinerariesDue {
  bool? success;
  String? message;
  List<Datum>? data;

  ItinerariesDue({
    this.success,
    this.message,
    this.data,
  });

  factory ItinerariesDue.fromJson(Map<String, dynamic>? json) => ItinerariesDue(
        success: json?["success"],
        message: json?["message"],
        data: json?["data"] == null
            ? []
            : List<Datum>.from(json?["data"]?.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toMap() => {
        "success": success,
        "message": message,
        "data":
            data == null ? [] : List<dynamic>.from(data?.map((x) => x.toMap())?? {}),
      };
}

class Datum {
  int? id;
  String? title;
  String? type;
  Target? target;
  String? year;
  DateTime? fromDate;
  DateTime? untilDate;
  String? submissionCode;
  bool? isValid;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Question>? questions;

  Datum({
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
    this.questions,
  });

  factory Datum.fromJson(Map<String, dynamic>? json) => Datum(
        id: json?["id"],
        title: json?["title"],
        type: json?["type"],
        target: targetValues.map[json?["target"]],
        year: json?["year"],
        fromDate: json?["from_date"] == null
            ? null
            : DateTime.parse(json?["from_date"]),
        untilDate: json?["until_date"] == null
            ? null
            : DateTime.parse(json?["until_date"]),
        submissionCode: json?["submission_code"],
        isValid: json?["is_valid"],
        deletedAt: json?["deleted_at"],
        createdAt: json?["created_at"] == null
            ? null
            : DateTime.parse(json?["created_at"]),
        updatedAt: json?["updated_at"] == null
            ? null
            : DateTime.parse(json?["updated_at"]),
        questions: json?["questions"] == null
            ? []
            : List<Question>.from(
                json?["questions"].map((x) => Question.fromJson(x))),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "title": title,
        "type": type,
        "target": targetValues.reverse[target],
        "year": year,
        "from_date": fromDate?.toIso8601String(),
        "until_date": untilDate?.toIso8601String(),
        "submission_code": submissionCode,
        "is_valid": isValid,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "questions": questions == null
            ? []
            : List<dynamic>.from(questions?.map((x) => x.toMap()) ?? {}),
      };
}

class Question {
  int? id;
  String? uuid;
  int? categoryId;
  String? question;
  QuestionForm? questionForm;
  String? closeEndedAnswerForm;
  OpenEndedAnswerForm? openEndedAnswerForm;
  Target? target;
  IndicatorType? indicatorType;
  int? isRequired;
  int? isValid;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  Pivot? pivot;
  List<AnswerOption>? answerOptions;
  Category? category;

  Question({
    this.id,
    this.uuid,
    this.categoryId,
    this.question,
    this.questionForm,
    this.closeEndedAnswerForm,
    this.openEndedAnswerForm,
    this.target,
    this.indicatorType,
    this.isRequired,
    this.isValid,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.pivot,
    this.answerOptions,
    this.category,
  });

  factory Question.fromJson(Map<String, dynamic>? json) => Question(
        id: json?["id"],
        uuid: json?["uuid"],
        categoryId: json?["category_id"],
        question: json?["question"],
        questionForm: questionFormValues.map[json?["question_form"]],
        closeEndedAnswerForm: json?["close_ended_answer_form"],
        openEndedAnswerForm:
            openEndedAnswerFormValues.map[json?["open_ended_answer_form"]],
        target: targetValues.map[json?["target"]],
        indicatorType: indicatorTypeValues.map[json?["indicator_type"]],
        isRequired: json?["is_required"],
        isValid: json?["is_valid"],
        deletedAt: json?["deleted_at"],
        createdAt: json?["created_at"] == null
            ? null
            : DateTime.parse(json?["created_at"]),
        updatedAt: json?["updated_at"] == null
            ? null
            : DateTime.parse(json?["updated_at"]),
        pivot: json?["pivot"] == null ? null : Pivot.fromJson(json?["pivot"]),
        answerOptions: json?["answer_options"] == null
            ? []
            : List<AnswerOption>.from(
                json?["answer_options"].map((x) => AnswerOption.fromJson(x))),
        category: json?["category"] == null
            ? null
            : Category.fromJson(json?["category"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "uuid": uuid,
        "category_id": categoryId,
        "question": question,
        "question_form": questionFormValues.reverse[questionForm],
        "close_ended_answer_form": closeEndedAnswerForm,
        "open_ended_answer_form":
            openEndedAnswerFormValues.reverse[openEndedAnswerForm],
        "target": targetValues.reverse[target],
        "indicator_type": indicatorTypeValues.reverse[indicatorType],
        "is_required": isRequired,
        "is_valid": isValid,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "pivot": pivot?.toMap(),
        "answer_options": answerOptions == null
            ? []
            : List<dynamic>.from(answerOptions?.map((x) => x.toMap()) ?? []),
        "category": category?.toMap(),
      };
}

class AnswerOption {
  int? id;
  int? questionId;
  String? answerOption;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  AnswerOption({
    this.id,
    this.questionId,
    this.answerOption,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory AnswerOption.fromJson(Map<String, dynamic>? json) => AnswerOption(
        id: json?["id"],
        questionId: json?["question_id"],
        answerOption: json?["answer_option"],
        deletedAt: json?["deleted_at"],
        createdAt: json?["created_at"] == null
            ? null
            : DateTime.parse(json?["created_at"]),
        updatedAt: json?["updated_at"] == null
            ? null
            : DateTime.parse(json?["updated_at"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "question_id": questionId,
        "answer_option": answerOption,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Category {
  int? id;
  String? uuid;
  String? name;
  String? description;
  QuestionForm? questionForm;
  String? closeEndedAnswerForm;
  OpenEndedAnswerForm? openEndedAnswerForm;
  Target? target;
  IndicatorType? indicatorType;
  dynamic isValid;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  Category({
    this.id,
    this.uuid,
    this.name,
    this.description,
    this.questionForm,
    this.closeEndedAnswerForm,
    this.openEndedAnswerForm,
    this.target,
    this.indicatorType,
    this.isValid,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic>? json) => Category(
        id: json?["id"],
        uuid: json?["uuid"],
        name: json?["name"],
        description: json?["description"],
        questionForm: questionFormValues.map[json?["question_form"]],
        closeEndedAnswerForm: json?["close_ended_answer_form"],
        openEndedAnswerForm:
            openEndedAnswerFormValues.map[json?["open_ended_answer_form"]],
        target: targetValues.map[json?["target"]],
        indicatorType: indicatorTypeValues.map[json?["indicator_type"]],
        isValid: json?["is_valid"],
        deletedAt: json?["deleted_at"],
        createdAt: json?["created_at"] == null
            ? null
            : DateTime.parse(json?["created_at"]),
        updatedAt: json?["updated_at"] == null
            ? null
            : DateTime.parse(json?["updated_at"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "uuid": uuid,
        "name": name,
        "description": description,
        "question_form": questionFormValues.reverse[questionForm],
        "close_ended_answer_form": closeEndedAnswerForm,
        "open_ended_answer_form":
            openEndedAnswerFormValues.reverse[openEndedAnswerForm],
        "target": targetValues.reverse[target],
        "indicator_type": indicatorTypeValues.reverse[indicatorType],
        "is_valid": isValid,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

enum IndicatorType { OUTCOME_INDICATORS, OUTPUT_INDICATORS }

final indicatorTypeValues = EnumValues({
  "outcome_indicators": IndicatorType.OUTCOME_INDICATORS,
  "output_indicators": IndicatorType.OUTPUT_INDICATORS
});

enum OpenEndedAnswerForm { OPEN_ENDED_NUMBER, OPEN_ENDED_TEXT }

final openEndedAnswerFormValues = EnumValues({
  "open_ended_number": OpenEndedAnswerForm.OPEN_ENDED_NUMBER,
  "open_ended_text": OpenEndedAnswerForm.OPEN_ENDED_TEXT
});

enum QuestionForm { CLOSE_ENDED, FILE_UPLOAD, OPEN_ENDED }

final questionFormValues = EnumValues({
  "close_ended": QuestionForm.CLOSE_ENDED,
  "file_upload": QuestionForm.FILE_UPLOAD,
  "open_ended": QuestionForm.OPEN_ENDED
});

enum Target { SCHOOL_OUTPUT }

final targetValues = EnumValues({"school_output": Target.SCHOOL_OUTPUT});

class Pivot {
  int? itineraryId;
  int? questionId;

  Pivot({
    this.itineraryId,
    this.questionId,
  });

  factory Pivot.fromJson(Map<String, dynamic>? json) => Pivot(
        itineraryId: json?["itinerary_id"],
        questionId: json?["question_id"],
      );

  Map<String, dynamic> toMap() => {
        "itinerary_id": itineraryId,
        "question_id": questionId,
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
