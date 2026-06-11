import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:msrc/c.dart';
import 'package:msrc/store.dart';

import '../models/pregnancy_tracker_questions_response_model.dart';

enum SubmissionType {
  weekly,
  termly,
}

class GirlsPregnancy extends StatefulWidget {
  final SubmissionType submissionType;

  const GirlsPregnancy({Key? key, required this.submissionType})
      : super(key: key);

  @override
  State<GirlsPregnancy> createState() => _GirlsPregnancyState();
}

class _GirlsPregnancyState extends State<GirlsPregnancy> {
  PregnancyTrackerQuestionsResponseModel
      _pregnancyTrackerQuestionsResponseModel =
      PregnancyTrackerQuestionsResponseModel();
  List<PregnancyTrackerQuestionsResponseDatum> questions = [];
  bool loading = true;
  Map<int, String> selectedOptions = {};
  Map<int, TextEditingController> textControllers = {};
  Map<int, List<String>> selectedMultipleOptions = {};
  Map<int, String?> errorMessages = {};
  List errorBag = [];

  String? _currentYear;
  List<int> _years = [];

  List<int> generateAcademicYears(int startYear, int numberOfYears) {
    return List.generate(numberOfYears, (index) {
      int year = startYear + index;
      return year;
    });
  }

  final weeks = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '10',
    '11',
    '12',
    '13',
    '14',
    '15',
    '16',
    '17',
    '18',
    '19',
    '20'
  ];
  String? _currentWeek;

  final terms = ['1', '2', '3'];
  String? _currentTerms;

  @override
  void initState() {
    super.initState();
    _years = generateAcademicYears(2020, 20);
    fetchAndInitialize();
  }

  FutureOr<void> fetchAndInitialize() async {
    await fetchQuestions();
    setState(() {
      for (int i = 0; i < questions.length; i++) {
        textControllers[i] = TextEditingController();
        selectedMultipleOptions[i] = [];
        errorMessages[i] = null;
      }
    });
  }

  FutureOr<void> fetchQuestions() async {
    var token = await Store.getToken();
    var school = await Store.getSchool();

    try {
      var response = await Dio().get(
        "$BASE_URL/pregnancy-tracker/questions?frequency=${widget.submissionType.name.toString()}",
        options: Options(headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json"
        }),
      );

      if (response.data["data"] != null) {
        _pregnancyTrackerQuestionsResponseModel =
            PregnancyTrackerQuestionsResponseModel.fromJson(response.data);
        setState(() {
          questions = _pregnancyTrackerQuestionsResponseModel.data ?? [];
          loading = false;
        });
      }
    } catch (e) {
      print("Error fetching questions: $e");
      setState(() => loading = false);
    }
  }

  void validateAndSubmit() async {
    var token = await Store.getToken();
    var school = await Store.getSchool();
    bool isValid = true;

    Map<String, dynamic> submissionData = {
      "submission_type": widget.submissionType.name.toString(),
      "term": _currentTerms,
      "year": _currentYear,
      "week": _currentWeek,
      "school_id": school.id,
      "responses": []
    };

    var errorMessage = "";

    if (_currentTerms == null) {
      errorMessage = "Select term number";
    } else if (_currentWeek == null) {
      errorMessage = "Select week number";
    } else if (_currentYear == null) {
      errorMessage = "Select year";
    }

    if (errorMessage.isNotEmpty && mounted) {
      alertDialog(context, errorMessage, status: "Validation Error");
      return;
    }

    setState(() {
      for (int i = 0; i < questions.length; i++) {
        String answer = "";

        if (questions[i].questionType == "open_ended_text" ||
            questions[i].questionType == "open_ended_numeric" ||
            questions[i].options == null) {
          answer = textControllers[i]?.text ?? "";
        } else if (questions[i].questionType == "close_ended_single_choice") {
          answer = selectedOptions[i] ?? "";
        } else if (questions[i].questionType == "close_ended_multiple_choice") {
          answer = selectedMultipleOptions[i]!.join(", ");
        }

        if (answer.isEmpty) {
          errorMessages[i] = "This field is required";
          isValid = false;
        } else {
          submissionData["responses"]
              .add({"question_id": questions[i].id, "response": answer});
          errorMessages[i] = null; // Clear error if input is valid
        }
      }
    });

    if (isValid) {
      for (int i = 0; i < questions.length; i++) {
        String answer = "";

        if (questions[i].questionType == "open_ended_text" ||
            questions[i].questionType == "open_ended_numeric" ||
            questions[i].options == null) {
          answer = textControllers[i]?.text ?? "";
        } else if (questions[i].questionType == "close_ended_single_choice") {
          answer = selectedOptions[i] ?? "";
        } else if (questions[i].questionType == "close_ended_multiple_choice") {
          answer = selectedMultipleOptions[i]!.join(", ");
        }

        print("Question: ${questions[i].question}, Answer: $answer");
      }
    }

    if (isValid && errorMessage.isEmpty) {
      errorMessages.clear();

      if (mounted) showLoaderDialog(context);

      try {
        var response = await Dio().post(
          "$BASE_URL/pregnancy-tracker/responses",
          data: submissionData,
          options: Options(headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json"
          }),
        );

        if (mounted) Navigator.pop(context);
        if (response.statusCode == 200) {
          if (mounted) {
            await alertDialog(context,
                'Submission made successfully'.toUpperCase());
          }
          if (mounted) Navigator.pop(context, "reload");
        }
      } catch (e) {
        if (mounted) Navigator.pop(context);
        if (e is DioException) {
          if (e.response == null) {
            setState(() {
              errorBag.add(e.message);
              loading = false;
            });
            return;
          }

          errorBag.add(e.response);
          errorBag.add(e.response);
          String errorMessage = e.response?.data['message'];

          print(e.response);

          if (mounted) alertDialog(context, errorMessage, status: 'Error');
        }
      }
    }
  }

  Widget getTermWeekWidget() {
    return Container(
      margin: const EdgeInsets.only(
        left: 5,
        right: 5,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Term Week Number',
                  style: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )),
              Container(
                width: 150,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButtonFormField<String>(
                    hint: const Text('Select'),
                    value: _currentWeek,
                    items: weeks.map((week) {
                      return DropdownMenuItem(
                        value: week,
                        child: Text(
                          '$week',
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _currentWeek = val),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget getTermWidget() {
    return Container(
      margin: const EdgeInsets.only(
        left: 5,
        right: 5,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Academic Term',
                  style: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )),
              Container(
                width: 150,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButtonFormField<String>(
                    value: _currentTerms,
                    hint: const Text('Select'),
                    items: terms.map((term) {
                      return DropdownMenuItem(
                        value: term,
                        child: Text(
                          '$term',
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _currentTerms = val),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xfff1f1f1),
        elevation: 0,
        leading: Builder(
          builder: (BuildContext context) {
            return Container(
              height: 45,
              width: 45,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Image.asset('assets/images/app_icon.png'),
              ),
            );
          },
        ),
        title: const Text(
          'Girls Pregnancy',
          style: TextStyle(
              color: Color(0xff000000),
              fontSize: 18,
              fontWeight: FontWeight.w400),
        ),
        actions: <Widget>[
          PopupMenuButton(
            onSelected: (result) async {
              if (result == 0) {
                Navigator.of(context).pop();
              }
            },
            icon: const Icon(
              Icons.more_vert_outlined,
              color: Color(0xffC6C6C6),
              size: 30.0,
            ),
            offset: Offset(0, kToolbarHeight),
            itemBuilder: (BuildContext context) => <PopupMenuEntry>[
              const PopupMenuItem(
                value: 0,
                child: Padding(
                  padding: EdgeInsets.only(left: 8.0, right: 25),
                  child: Text(
                    'Back',
                    style: TextStyle(
                        color: Color(0xff3e3956),
                        fontSize: 20,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: loading
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.37),
                    const Center(
                      child: CircularProgressIndicator(),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              )
            : Column(
                children: [
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(
                          left: 5,
                          right: 5,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                    child: const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'Academic Year',
                                    style: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                )),
                                Container(
                                  width: 150,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: DropdownButtonFormField<String>(
                                      hint: const Text('Select'),
                                      value: _currentYear,
                                      items: _years.map((year) {
                                        return DropdownMenuItem(
                                          value: year.toString(),
                                          child: Text(
                                            '$year',
                                            style: const TextStyle(
                                              color: Color(0xff000000),
                                              fontSize: 18,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (val) =>
                                          setState(() => _currentYear = val),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      getTermWidget(),
                      getTermWeekWidget(),
                    ],
                  ),
                  ...questions.asMap().entries.map((entry) {
                    final question = entry.value;
                    final index = entry.key;
                    return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                question.question ?? "",
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (question.questionType == "open_ended_text" ||
                                question.questionType == "open_ended_numeric" ||
                                question.options == null)
                              TextField(
                                controller: textControllers[index],
                                keyboardType: question.questionType ==
                                        "open_ended_numeric"
                                    ? TextInputType.number
                                    : TextInputType.text,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  errorText: errorMessages[index],
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    errorMessages[index] =
                                        value.trim().isNotEmpty
                                            ? null
                                            : "This field is required";
                                  });
                                },
                              ),
                            if (question.questionType ==
                                    "close_ended_single_choice" &&
                                question.options != null)
                              Column(
                                children: question.options!.map((option) {
                                  return RadioListTile(
                                    title: Text(option),
                                    value: option,
                                    groupValue: selectedOptions[index],
                                    onChanged: (value) {
                                      setState(() {
                                        selectedOptions[index] =
                                            value.toString();
                                        errorMessages[index] = null;
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            if (question.questionType ==
                                    "close_ended_multiple_choice" &&
                                question.options != null)
                              Column(
                                children: question.options!.map((option) {
                                  return CheckboxListTile(
                                    title: Text(option),
                                    value: selectedMultipleOptions[index]!
                                        .contains(option),
                                    onChanged: (bool? value) {
                                      setState(() {
                                        if (value == true) {
                                          selectedMultipleOptions[index]!
                                              .add(option);
                                        } else {
                                          selectedMultipleOptions[index]!
                                              .remove(option);
                                        }
                                        errorMessages[index] =
                                            selectedMultipleOptions[index]!
                                                    .isNotEmpty
                                                ? null
                                                : errorMessages[index];
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            const SizedBox(height: 16),
                          ],
                        ));
                  }),
                  Container(
                    margin: const EdgeInsets.all(10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // backgroundColor: const Color(0xff00c66f),
                        minimumSize: Size(double.infinity, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          side: const BorderSide(color: Color(0xff00c66f)),
                        ),
                      ),
                      onPressed: validateAndSubmit,
                      child: const Text("Submit"),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
