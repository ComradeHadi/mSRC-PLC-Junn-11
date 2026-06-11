import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import "package:flutter/material.dart";
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

import '../c.dart';
import '../store.dart';

class Question {
  final int? id;
  final String? uuid;
  final String? questionType;
  final String? question;
  final String? closeEndedAnswerForm;
  final String? openEndedAnswerForm;
  final String? itineraryType;
  final String? target;
  final int? isRequired;
  final int? isValid;
  final DateTime? deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<AnswerOption>? answerOptions;
  String? answerText;
  String? filePath;
  List<AnswerOption>? selectedOptions; // New property to store selected options

  Question({
    this.id,
    this.uuid,
    this.questionType,
    this.question,
    this.closeEndedAnswerForm,
    this.openEndedAnswerForm,
    this.itineraryType,
    this.target,
    this.isRequired,
    this.isValid,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.answerOptions,
    this.answerText,
    this.filePath,
    this.selectedOptions =
        const [], // Initialize selected options as an empty list
  });
}

class AnswerOption {
  final int? id;
  final int? questionId;
  final String? answerOption;
  final DateTime? deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  AnswerOption({
    this.id,
    this.questionId,
    this.answerOption,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });
}

class DropdownQuestion extends StatefulWidget {
  final Question? question;
  List<AnswerOption> selectedOptions;
  final Function(List<AnswerOption>) onSelectionChanged;

  DropdownQuestion({
    Key? key,
    this.question,
    required this.selectedOptions,
    required this.onSelectionChanged,
  }) : super(key: key);

  @override
  _DropdownQuestionState createState() => _DropdownQuestionState();
}

class _DropdownQuestionState extends State<DropdownQuestion> {
  late List<AnswerOption> selectedOptions;

  final ImagePicker _picker = ImagePicker();

  XFile? _imageFile;
  List<XFile?>? _imageFileList;
  List<File>? _files;

  @override
  void initState() {
    super.initState();
    selectedOptions = widget
        .selectedOptions; // Initialize selectedOptions from the widget parameter
  }

  PlatformFile? _fileResult;

  FutureOr<void> _pickFiles() async {
    try {
      PlatformFile? result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf', 'doc', 'docx'],
      ).then((value) => value?.files.first);

      if (result != null) {
        setState(() {
          _fileResult = result;
        });
      }
      Navigator.pop(context);
    } catch (e) {
      print('Error picking files: $e');
    }
  }

  FutureOr<void> _showChoiceDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              "CHOOSE OPTION",
              style: TextStyle(color: Colors.blue),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  const Divider(
                    height: 1,
                    color: Colors.blue,
                  ),

                  // _selectMultipleFromDesktop
                  Platform.isWindows
                      ? ListTile(
                          onTap: () {
                            _selectMultipleFromDesktop(context);
                          },
                          title: const Text("Select File"),
                          leading: const Icon(
                            Icons.camera,
                            color: Colors.blue,
                          ),
                        )
                      : ListTile(
                          onTap: () {
                            // _selectMultiple(context);
                            _pickFiles();
                          },
                          title: const Text("Select File"),
                          leading: const Icon(
                            Icons.camera,
                            color: Colors.blue,
                          ),
                        ),
                ],
              ),
            ),
          );
        });
  }

  void _selectMultipleFromDesktop(BuildContext context) async {
    print("SELECT MULTIPLE IMAGE SFROM DESKTOP");

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ["jpg", "png"],
    );

    if (result != null) {
      setState(() {
        _files = result.paths.map((path) => File(path ?? "")).toList();
      });
      if (mounted) Navigator.pop(context);
    } else {
      print("user cancelled the picker");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
            child: Text(
              widget.question?.question ?? "",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xff0a5b9a),
              ),
            ),
          ),
          if (widget.question?.questionType == 'open_ended' ||
              widget.question?.questionType == 'close_ended')
            if ((widget.question?.questionType == 'open_ended' &&
                    (widget.question?.answerText == null ||
                        widget.question?.answerText?.isEmpty == true)) ||
                (widget.question?.questionType == 'close_ended' &&
                    (widget.question?.selectedOptions == null ||
                        widget.question?.selectedOptions?.isEmpty == true)))
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                child: const Text(
                  'Please answer this question',
                  style: TextStyle(color: Colors.red),
                ),
              ),
          if (widget.question?.questionType == 'open_ended')
            if (widget.question?.openEndedAnswerForm == 'open_ended_number')
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Enter a number...',
                ),
                onChanged: (String value) {
                  widget.question?.answerText = value;
                  setState(() {});
                },
              )
            else
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Enter your answer...',
                ),
                onChanged: (String value) {
                  widget.question?.answerText = value;
                  setState(() {});
                },
              ),
          if (widget.question?.questionType == 'close_ended')
            if (widget.question?.closeEndedAnswerForm == 'single_select')
              Column(
                children: (widget.question?.answerOptions ?? [])
                    .map((AnswerOption option) {
                  return RadioListTile<AnswerOption>(
                    activeColor: Theme.of(context).primaryColor,
                    title: Text(
                      option.answerOption ?? "",
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    value: option,
                    groupValue:
                        selectedOptions.isNotEmpty ? selectedOptions[0] : null,
                    onChanged: (AnswerOption? newValue) {
                      setState(() {
                        if (newValue != null) {
                          selectedOptions = [newValue];
                          widget.question?.selectedOptions = selectedOptions;
                        }
                      });
                    },
                  );
                }).toList(),
              )
            else
              Column(
                children: (widget.question?.answerOptions ?? [])
                    .map((AnswerOption option) {
                  return CheckboxListTile(
                    activeColor: Theme.of(context).primaryColor,
                    title: Text(
                      option.answerOption ?? "",
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    value: selectedOptions.contains(option),
                    onChanged: (bool? newValue) {
                      setState(() {
                        if (newValue != null) {
                          if (newValue) {
                            selectedOptions.add(option);
                          } else {
                            selectedOptions.remove(option);
                          }
                          widget.question?.selectedOptions = selectedOptions;
                          widget.onSelectionChanged(selectedOptions);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
          if (widget.question?.questionType == 'file_upload')
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        // backgroundColor: Theme.of(context).primaryColor,
                        ),
                    onPressed: () async {
                      await _showChoiceDialog(context);

                      if (_fileResult?.path != null) {
                        List<int> imageBytes =
                            File(_fileResult?.path ?? "").readAsBytesSync();
                        String mimeType =
                            lookupMimeType(_fileResult?.path ?? "") ??
                                "application/octet-stream";
                        String base64Image =
                            "data:$mimeType;base64,${base64Encode(imageBytes)}";
                        setState(() {
                          widget.question?.filePath = base64Image;
                        });
                      }
                      // setState(() {});
                    },
                    child: const Text(
                      'Select File',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),

                  if (_fileResult != null)
                    Container(
                      margin: const EdgeInsets.only(top: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(0),
                        border: Border.all(
                          width: 0.3,
                          color: Colors.grey[400]!,
                        ),
                      ),
                      child: _buildFileWidget(_fileResult),
                    ),

                  //   ListTile(
                  //   title: file. Text(file.name),
                  //   subtitle: Image.file(
                  //     File(file.path ?? ""),
                  //     fit: BoxFit.cover,
                  //   ),
                  // );
                ],
              ),
            )
        ],
      ),
    );
  }

  Widget _buildFileWidget(PlatformFile? file) {
    if (file?.extension == 'jpg' ||
        file?.extension == 'jpeg' ||
        file?.extension == 'png') {
      return Image.file(
        File(file?.path ?? ""),
        fit: BoxFit.cover,
      );
    } else if (file?.extension == 'pdf' ||
        file?.extension == 'doc' ||
        file?.extension == 'docx') {
      return ListTile(
        title: Text(file?.name ?? ""),
        leading: const Icon(Icons.description),
      );
    } else {
      return Container();
    }
  }
}

class QuestionWithAnswer {
  final int? questionId;
  final String? question;
  final String? answer;
  final String? questionType;

  QuestionWithAnswer({
    this.questionId,
    this.question,
    this.answer,
    this.questionType,
  });
}

class SubmitItinerary extends StatefulWidget {
  final String itineraryId;
  final String type;
  final String title;
  final String submissionCode;

  static const routeName = "/itineraries_details_test";

  const SubmitItinerary({
    Key? key,
    required this.itineraryId,
    required this.type,
    required this.title,
    required this.submissionCode,
  }) : super(key: key);

  @override
  State<SubmitItinerary> createState() => _SubmitItineraryState();
}

class _SubmitItineraryState extends State<SubmitItinerary> {
  @override
  void initState() {
    setState(() {
      Store.itineraries = [];
    });
    fetchItineraries();
    super.initState();
  }

  var loading = false;
  List errorBag = [];
  List _questions = [];
  List<AnswerOption> selectedOptions = [];

  fetchItineraries() async {
    setState(() {
      loading = true;
    });

    var token = await Store.getToken();
    var user = await Store.getUser();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();
    try {
      var res = await dio.get(
          "$BASE_URL/right-to-play/itinerary/${widget.itineraryId}/show",
          options: options);

      if (res.data['success']) {
        var response = res.data['data'];

        List<Question> questions =
            (response['questions'] as List<dynamic>).map((data) {
          List<AnswerOption>? answerOptions =
              ((data['answer_options'] != null ||
                          data['answer_options'].isNotEmpty() == true)
                      ? (data['answer_options'] as List<dynamic>)
                      : [])
                  .map((option) {
            return AnswerOption(
              id: option?['id'],
              questionId: option?['question_id'],
              answerOption: option?['answer_option'],
              deletedAt: option?['deleted_at'] != null
                  ? DateTime.parse(option?['deleted_at'])
                  : DateTime.now(),
              createdAt: option?['created_at'] != null
                  ? DateTime.parse(option?['created_at'])
                  : DateTime.now(),
              updatedAt: option?['updated_at'] != null
                  ? DateTime.parse(option?['updated_at'])
                  : DateTime.now(),
            );
          }).toList();

          return Question(
            id: data?['id'],
            uuid: data?['uuid'],
            questionType: data?['question_form'],
            question: data?['question'],
            closeEndedAnswerForm: data?['close_ended_answer_form'],
            openEndedAnswerForm: data?['open_ended_answer_form'],
            itineraryType: data?['itinerary_type'],
            target: data?['target'],
            isRequired: data?['is_required'],
            isValid: data?['is_valid'],
            deletedAt: data?['deleted_at'] != null
                ? DateTime.parse(data?['deleted_at'])
                : DateTime.now(),
            createdAt: data?['created_at'] != null
                ? DateTime.parse(data?['created_at'])
                : DateTime.now(),
            updatedAt: data?['updated_at'] != null
                ? DateTime.parse(data?['updated_at'])
                : DateTime.now(),
            answerOptions: answerOptions,
            answerText: "",
          );
        }).toList();

        setState(() {
          _questions = questions;
        });
      }
    } catch (e) {
      print(e);

      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        errorBag.add(e.response);
        String errorMessage = e.response?.data['message'];

        print(e.response?.data['message']);

        alertDialog(context, errorMessage, status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

  //submit function
  void submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    // Check if any question is unanswered
    if (_questions.any((question) =>
        (question.questionType == 'open_ended' &&
            (question.answerText == null || question.answerText?.isEmpty)) ||
        (question.questionType == 'close_ended' &&
            (question.selectedOptions == null ||
                question.selectedOptions?.isEmpty)) ||
        (question.questionType == 'file_upload' &&
            (question.filePath == null || question.filePath?.isEmpty)))) {
      setState(() {
        errorBag.add('Please answer all questions');
      });
      alertDialog(context, errorBag.first, status: 'Error');
      return;
    }

    print("-------HERE2------");

    // await alertDialog(context, "About to submit ${widget.type} itinerary");

    var dio = Store.dioRun();

    var questionWithAnswers = [];

    for (Question question in _questions) {
      dynamic answer = '';

      if (question.questionType == 'open_ended') {
        answer = ' ${question.answerText}';
      } else if (question.questionType == 'close_ended') {
        if (question.closeEndedAnswerForm == 'single_select') {
          if (question.selectedOptions?.isNotEmpty == true) {
            answer = '';
            for (AnswerOption option in question.selectedOptions ?? []) {
              answer += '${option.answerOption}, ';
            }
            answer = answer.substring(
                0, answer.length - 2); // Remove trailing comma and space
          } else {
            answer = 'No options selected';
          }
        } else if (question.closeEndedAnswerForm == 'multiple_select') {
          if (question.selectedOptions?.isNotEmpty == true) {
            // Gather the IDs of the checked items for multiple select close-ended questions
            List<String> selectedIds = [];
            for (AnswerOption option in question.selectedOptions ?? []) {
              selectedIds.add(option.id.toString());
            }
            answer = selectedIds;
          } else {
            answer = 'No options selected';
          }
        }
      } else if (question.questionType == 'file_upload') {
        if (question.answerText != null &&
            question.filePath?.isNotEmpty == true) {
          answer = question.filePath ?? "";
        } else {
          answer = 'No file selected';
        }
      }

      questionWithAnswers.add({
        "question_id": question.id,
        "question": question.question,
        "answer": answer,
        "type": question.questionType
      });

      print('Question: ${question.question}');
      print(answer);
      print('---');
    }

    try {
      var token = await Store.getToken();

      print("-------HERE3------");

      var headers = {
        "authorization": "Bearer $token",
        "accept": "application/json"
      };

      var options = Options(headers: headers);

      var user = await Store.getUser();
      var school = await Store.getSchool();

      debugPrint("SCHOOL ID ${school.id}");

      var body = {
        "school_id": user.scopeId,
        "itinerary_id": widget.itineraryId,
        "submission_code": widget.submissionCode,
        "question_with_answers": questionWithAnswers,
      };

      debugPrint("BODY $body");

      if (mounted) showLoaderDialog(context);

      var res = await dio.post(
          "$BASE_URL/right-to-play/school/itineraries/submission",
          data: body,
          options: options);
      if (mounted) Navigator.pop(context);
      if (res.data['success']) {
        if (mounted) {
          await alertDialog(context,
              '${widget.title} itinerary submitted successfully'.toUpperCase());
        }
        print("-----------------HERE4----------------");
        if (mounted) Navigator.pop(context, "reload");
      }
    } catch (e) {
      if (mounted) Navigator.pop(context);
      if (e is DioError) {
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

    setState(() {
      loading = false;
    });
  }

  @override
  void didChangeDependencies() {
    // var items =
    //     ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    // _itinerary_title = items['title']!;
    // _id = items['id']!;
    // _type = items['type'];
    //
    // if (_itinerary_title.isNotEmpty) {
    //   debugPrint("ITINERARIES $_itinerary_title");
    // } else {}

    super.didChangeDependencies();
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
        title: Text(
          "${widget.title} (${widget.submissionCode.replaceRange(3, (widget.submissionCode.length ?? 0 - 1), "**")})",
          style: const TextStyle(
            color: Color(0xff000000),
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: <Widget>[
          PopupMenuButton(
            onSelected: (result) async {
              if (result == 0) {
                Navigator.of(context).pop("reload");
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
            : _questions.isEmpty
                ? const Center(
                    child: Text("No data found"),
                  )
                : Column(
                    children: [
                      const SizedBox(height: 20),
                      Text("Please answer all questions under this itinerary"),
                      const SizedBox(height: 10),
                      Column(
                        children: _questions.map((question) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            child: DropdownQuestion(
                              question: question,
                              selectedOptions: selectedOptions,
                              onSelectionChanged:
                                  (List<AnswerOption> updatedOptions) {
                                setState(() {
                                  selectedOptions = updatedOptions;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(top: 10, bottom: 30, left: 30, right: 30),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            // backgroundColor: const Color(0xff00c66f),
            minimumSize: Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
              side: const BorderSide(color: Color(0xff00c66f)),
            ),
          ),
          onPressed: submit,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 8, right: 8, bottom: 8, left: 70),
                child: Text(
                  'Submit Itinerary',
                  style: TextStyle(
                    color: Color(0xffffffff),
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(math.pi),
                child: const Icon(
                  Icons.reply,
                  color: Color(0xffffffff),
                  size: 30.0,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
