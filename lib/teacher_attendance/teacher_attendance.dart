import 'dart:convert';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/subject.dart';
import 'package:msrc/models/teacher.dart';
import 'package:msrc/report/report.dart';
import 'package:msrc/set_week_details/set_week_details.dart';

import '../c.dart';
import '../store.dart'; // import this

enum SingingCharacter { male, female }

class TeacherAttendance extends StatefulWidget {
  const TeacherAttendance({Key? key}) : super(key: key);

  @override
  _TeacherAttendanceState createState() => _TeacherAttendanceState();
}

class _TeacherAttendanceState extends State<TeacherAttendance> {
  List<Teacher> teacher_names = [];
  int? _currentTeacherNames = null;

  final units = ['-', '1', '2', '3', '4', '5', '6', '7', '8'];
  List<String?> _currentSubjects = [];

  final presents = ['0', '1', '2', '3', '4', '5'];
  String? _currentPresents = '0';

  final day_absents = ['0', '1', '2', '3', '4', '5'];
  String? _currentDayAbsent = '0';

  final position = ['-', '0', '1', '2', '3', '4', '5'];
  String? _currentPosition = '0';

  final punctuals = ['0', '1', '2', '3', '4', '5'];
  String? _currentPunctuals = '0';

  final permissions = ['0', '1', '2', '3', '4', '5'];
  String? _currentPermissions = '0';

  final without_permissions = ['0', '1', '2', '3', '4', '5'];
  String? _currentWithoutPermissions = '0';

  final lessons = ['-', 'good', 'fair', 'poor', 'not prepared', 'N/A'];
  String? _currentLessons = '-';

  final exercises_given = [
    '0',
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
    '20',
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
    '28',
    '29',
    '30'
  ];
  String? _currentExercisesGiven = '0';

  final exercises_marked = [
    '0',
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
    '20',
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
    '28',
    '29',
    '30'
  ];
  String? _currentExercisesMarked = '0';

  String _school_name = '';
  String _current_day = '';
  String _currentTermWeeks = '';
  String _current_term = '';

  String _currentSemesterWeeks = '';
  String _current_semester = '';
  String _current_year = '';

  String _currentSemesterSessionDays = '';
  String _currentTermlySessionDays = '';

  int _current_school_id = -1;
  List<Subject> _subjects = [];

  var _commentsController = TextEditingController();

  var loading = false;
  final _formKey = GlobalKey<FormState>();

  List errorBag = [];

  @override
  void initState() {
    init();
    print("------Inside Init state--------");
    super.initState();
  }

  init() async {
    fetchTeacher();
    var weekDetail = await Store.getCurrentWeekDetail();

    if (weekDetail['term_week'] == null ||
        weekDetail['sem_week'] == null ||
        weekDetail['year'] == null ||
        weekDetail['term_days'] == null ||
        weekDetail['sem_days'] == null
    ) {
      await alertDialog(context, 'Please set weekly details');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SetWeekDetails()),
      );
    }

    var school = await Store.getSchool();
    var subjects = await Store.getSubjects();

    setState(() {
      _school_name = school.name;
      _current_school_id = school.id;
      _subjects = subjects;

      _current_day = weekDetail['day']!;
      _current_term = weekDetail['term']!;
      _current_semester = weekDetail['sem']!;
      _current_year = weekDetail['year']!;

      _currentTermWeeks = weekDetail['term_week']!;
      _currentSemesterWeeks = weekDetail['sem_week']!;

      _currentSemesterSessionDays = weekDetail['sem_days']!;
      _currentTermlySessionDays = weekDetail['term_days']!;

      if (_currentTermlySessionDays == 0.toString()) {
        print("CHECK1 ------- HERE --1");
        _current_day = _currentSemesterSessionDays;

        print("CURRENT DAY ------ $_current_day ---1");
      }

      if (_currentSemesterSessionDays == 0.toString()) {
        print("CHECK2 ------- HERE --2");
        _current_day = _currentTermlySessionDays;

        print("CURRENT DAY ------ $_current_day ---2");
      }

      for (int i = 0; i <= _subjects.length; i++) {
        _currentSubjects.insert(i, '-');
      }
    });
  }

  fetchTeacher() async {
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
      var res = await dio.get("$BASE_URL/school/teachers/${user.scopeId}",
          options: options);

      if (res.data['success']) {
        //print(res.data['data']);

        Store.setTeachers(res.data['data']);

        // teacher_names = Teacher.decode(jsonEncode(res.data['data']));
        teacher_names = await Store.getTeachers();

        print(
            "----------${teacher_names.where((tN) => tN.id == _currentTeacherNames)}------------------");
        // _currentTeacherNames = teacher_names[0].id;
      }
    } catch (e) {
      print(e);
      teacher_names = await Store.getTeachers();
      // _currentTeacherNames = teacher_names[0].id;
      print(
          "----------${teacher_names.map((t_n) => print(t_n))} ------------------");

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

  List<Widget> getSubjects() {
    return _subjects.map((subject) {
      var index = _subjects.indexOf(subject);
      return Expanded(
        child: Container(
          margin: EdgeInsets.only(right: 15),
          child: Column(
            children: [
              Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Color(0xff0a5b9a),
                  ),
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 10,
                      right: 10,
                      top: 15,
                      bottom: 15,
                    ),
                    child: Text(
                      subject.name,
                      style: const TextStyle(
                        color: Color(0xffffffff),
                        fontStyle: FontStyle.italic,
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
              Container(
                alignment: Alignment.topLeft,
                child: Container(
                  height: 45,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: DropdownButtonFormField<String>(
                      value: _currentSubjects[index],
                      items: units.map((unit) {
                        return DropdownMenuItem(
                          value: unit,
                          child: Text(
                            '$unit',
                            style: const TextStyle(
                              color: Color(0xff000000),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) =>
                          setState(() => _currentSubjects[index] = val),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  String? _currentPresentsValidator(String? value) {
    if (int.parse(value!) > (int.parse(_current_day)) ||
        (int.parse(value) + (int.parse(_currentPunctuals!))) >
            2 * (int.parse(_current_day)) ||
        (int.parse(_current_day)) -
                (int.parse(_currentPermissions!) +
                    (int.parse(_currentWithoutPermissions!))) !=
            (int.parse(_currentPresents!))) {
      return "invalid input";
    }
  }

  String? _currentPunctualsValidator(String? value) {
    if (int.parse(value!) > (int.parse(_current_day)) ||
        (int.parse(value) + (int.parse(_currentPresents!))) >
            2 * (int.parse(_current_day)) ||
        (int.parse(_current_day)) -
                (int.parse(_currentPermissions!) +
                    (int.parse(_currentWithoutPermissions!))) !=
            (int.parse(_currentPresents!)) ||
        int.parse(value) > (int.parse(_currentPresents!))) {
      return "invalid input";
    }
  }

  String? _currentPermissionsValidator(String? value) {
    if (int.parse(value!) > (int.parse(_current_day)) ||
        (int.parse(value) + (int.parse(_currentWithoutPermissions!))) !=
            (int.parse(_current_day)) - (int.parse(_currentPresents!))) {
      return "invalid input";
    }
    return null;
  }

  String? _currentWithoutPermissionsValidator(String? value) {
    if (int.parse(value!) > (int.parse(_current_day)) ||
        (int.parse(value) + (int.parse(_currentPermissions!))) !=
            (int.parse(_current_day)) - (int.parse(_currentPresents!))) {
      return "invalid input";
    }
    return null;
  }

  String? _currentExercisesGivenValidator(String? value) {
    // if (int.parse(value!) > (int.parse(_currentExercisesGiven!))) {
    //   return "invalid input";
    // }
    return null;
  }

  String? _currentExercisesMarkedValidator(String? value) {
    if (int.parse(value!) > (int.parse(_currentExercisesGiven!))) {
      return "invalid input";
    }
    return null;
  }

  _addEntry() async {
    if (!_formKey.currentState!.validate()) {
      print("Invalid form input");
      return;
    }
    print("-------------HELLO------------");
    // good job done

    if ((int.parse(_currentPresents!)) > (int.parse(_current_day)) ||
        (int.parse(_currentPunctuals!)) > (int.parse(_current_day)) ||
        (int.parse(_currentPermissions!)) > (int.parse(_current_day)) ||
        (int.parse(_currentWithoutPermissions!)) > (int.parse(_current_day))) {
      print("-----Checking validity 1------");
      return;
    }

    if (((int.parse(_currentPresents!)) + (int.parse(_currentPunctuals!))) ==
            2 * (int.parse(_current_day)) &&
        ((int.parse(_currentPermissions!)) +
                (int.parse(_currentWithoutPermissions!))) >
            (int.parse(_current_day))) {
      print("-----Checking validity 2-----");
      return;
    }

    if ((int.parse(_currentPresents!)) < (int.parse(_currentPunctuals!))) {
      print("-----Checking validity 3-----");
      return;
    }

    if (((int.parse(_currentPresents!)) +
            (int.parse(_currentPermissions!)) +
            (int.parse(_currentWithoutPermissions!))) !=
        (int.parse(_current_day))) {
      print("-----Checking validity 4-----");
      return;
    }

    print("-------------BYPASSED ALL VALIDATIONS------------");

    errorBag.clear();
    //
    //   if ( !formKey.currentState!.validate()) {
    //     return;
    //   }

    print(_commentsController.text);

    var _teacher_name =
        teacher_names.firstWhere((tN) => tN.id == _currentTeacherNames);
    print("--------------------${_teacher_name.first_name}");
    print("--------------------${_teacher_name.last_name}");
    print("--------------------${_teacher_name.email}");

    ///1
    List<Map<String, String>> preview = [];

    preview.add({
      "Teacher name": _teacher_name.first_name ?? "" + " " + (_teacher_name.last_name ?? ""),
      "Week number": _currentTermWeeks,
      "Semester week number": _currentSemesterWeeks,
      "Term": _current_term,
      "Semester": _current_semester,
      "Year": _current_year,
      "Days present": _currentPresents.toString(),
      "Days absent": (int.parse(_currentPermissions!) +
              int.parse(_currentWithoutPermissions!))
          .toString(),
      "Reason of absence": "",
      "School session days": _current_day.toString(),
      "Days punctual": _currentPunctuals.toString(),
      "Days absent with permission": _currentPermissions.toString(),
      "Days absent without permission": _currentWithoutPermissions.toString(),
      "Lesson plan ratings": _currentLessons.toString(),
      "Excises given": _currentExercisesGiven.toString(),
      "Excises marked": _currentExercisesMarked.toString(),
      "Comments": _commentsController.text.toString()
    });

    print(
        "----------${teacher_names.where((tN) => tN.id == _currentTeacherNames)}------------------");

    //3 SHOW DIALOG
    var result = await previewDialog(context, preview);

    //4
    if (!result) {
      return;
    }

    setState(() {
      loading = true;
    });
    //
    showLoaderDialog(context);

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var units_covered = [];

    for (int j = 0; j < _subjects.length; j++) {
      units_covered.add(
        {
          "subject_id": _subjects[j].id,
          "units_covered": _currentSubjects[j],
        },
      );
    }

    var options = Options(headers: headers);
    var body = {
      "week_number": _currentTermWeeks,
      "semester_week_number": _currentSemesterWeeks,
      "term": _current_term,
      "semester": _current_semester,
      "year": _current_year,
      "teacher_id": _currentTeacherNames,
      "days_present": _currentPresents,
      "days_absent": int.parse(_currentPermissions!) +
          int.parse(_currentWithoutPermissions!),
      "position": _currentPosition,
      "reason_of_absence": "",
      "school_session_days": _current_day,
      "days_punctual": _currentPunctuals,
      "days_absent_with_permission": _currentPermissions,
      "days_absent_without_permission": _currentWithoutPermissions,
      "lesson_plan_ratings": _currentLessons,
      "excises_given": _currentExercisesGiven,
      "excises_marked": _currentExercisesMarked,
      "units_covered": units_covered,
      "comments": _commentsController.text.toString()
    };

    var dio = Store.dioRun();
    try {
      var res = await dio.post("$BASE_URL/teacher-attendance",
          data: body, options: options);
      Navigator.pop(context);

      if (res.data['success']) {
        await alertDialog(context, 'teacher attendance created successfully');
        setState(() {
          _currentPresents = '0';

          _currentDayAbsent = '0';

          _currentPosition = '0';

          _currentPunctuals = '0';

          _currentPermissions = '0';

          _currentWithoutPermissions = '0';

          _currentLessons = '-';
          _commentsController.text = "";
        });
      }
    } catch (e) {
      Navigator.pop(context);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        errorBag.add(e.response);
        alertDialog(context, errorBag.toString().substring(29, 55),
            status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

  submit() async {
    if (!_formKey.currentState!.validate()) {
      print("Invalid form input");
      return;
    }
    print("-------------HELLO------------");
    // good job done

    if ((int.parse(_currentPresents!)) > (int.parse(_current_day)) ||
        (int.parse(_currentPunctuals!)) > (int.parse(_current_day)) ||
        (int.parse(_currentPermissions!)) > (int.parse(_current_day)) ||
        (int.parse(_currentWithoutPermissions!)) > (int.parse(_current_day))) {
      print("-----Checking validity 1------");
      return;
    }

    if (((int.parse(_currentPresents!)) + (int.parse(_currentPunctuals!))) ==
            2 * (int.parse(_current_day)) &&
        ((int.parse(_currentPermissions!)) +
                (int.parse(_currentWithoutPermissions!))) >
            (int.parse(_current_day))) {
      print("-----Checking validity 2-----");
      return;
    }

    if ((int.parse(_currentPresents!)) < (int.parse(_currentPunctuals!))) {
      print("-----Checking validity 3-----");
      return;
    }

    if (((int.parse(_currentPresents!)) +
            (int.parse(_currentPermissions!)) +
            (int.parse(_currentWithoutPermissions!))) !=
        (int.parse(_current_day))) {
      print("-----Checking validity 4-----");
      return;
    }

    print("-------------BYPASSED ALL VALIDATIONS------------");

    errorBag.clear();
    //
    //   if ( !formKey.currentState!.validate()) {
    //     return;
    //   }

    print(_commentsController.text);

    var _teacher_name =
        teacher_names.firstWhere((tN) => tN.id == _currentTeacherNames);
    print("--------------------${_teacher_name.first_name}");
    print("--------------------${_teacher_name.last_name}");

    ///1
    List<Map<String, String>> preview = [];

    preview.add({
      "Teacher name": _teacher_name.first_name ?? "" + " " + (_teacher_name.last_name ?? ""),
      "Week number": _currentTermWeeks,
      "Semester week number": _currentSemesterWeeks,
      "Term": _current_term,
      "Semester": _current_semester,
      "Year": _current_year,
      "Days present": _currentPresents.toString(),
      "Days absent": (int.parse(_currentPermissions!) +
              int.parse(_currentWithoutPermissions!))
          .toString(),
      "Reason of absence": "",
      "School session days": _current_day.toString(),
      "Days punctual": _currentPunctuals.toString(),
      "Days absent with permission": _currentPermissions.toString(),
      "Days absent without permission": _currentWithoutPermissions.toString(),
      "Lesson plan ratings": _currentLessons.toString(),
      "Excises given": _currentExercisesGiven.toString(),
      "Excises marked": _currentExercisesMarked.toString(),
      "Comments": _commentsController.text.toString()
    });

    print(
        "----------${teacher_names.where((tN) => tN.id == _currentTeacherNames)}------------------");

    //3 SHOW DIALOG
    var result = await previewDialog(context, preview);

    //4
    if (!result) {
      return;
    }

    setState(() {
      loading = true;
    });
    //
    showLoaderDialog(context);

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var units_covered = [];

    for (int j = 0; j < _subjects.length; j++) {
      units_covered.add(
        {
          "subject_id": _subjects[j].id,
          "units_covered": _currentSubjects[j],
        },
      );
    }

    var options = Options(headers: headers);
    var body = {
      "week_number": _currentTermWeeks,
      "semester_week_number": _currentSemesterWeeks,
      "term": _current_term,
      "semester": _current_semester,
      "year": _current_year,
      "teacher_id": _currentTeacherNames,
      "days_present": _currentPresents,
      "days_absent": int.parse(_currentPermissions!) +
          int.parse(_currentWithoutPermissions!),
      "position": _currentPosition,
      "reason_of_absence": "",
      "school_session_days": _current_day,
      "days_punctual": _currentPunctuals,
      "days_absent_with_permission": _currentPermissions,
      "days_absent_without_permission": _currentWithoutPermissions,
      "lesson_plan_ratings": _currentLessons,
      "excises_given": _currentExercisesGiven,
      "excises_marked": _currentExercisesMarked,
      "units_covered": units_covered,
      "comments": _commentsController.text.toString()
    };

    var dio = Store.dioRun();
    try {
      var res = await dio.post("$BASE_URL/teacher-attendance",
          data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'Teacher Attendance Created Successfully');

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (ctx) => const Report()),
        );
        // Navigator.of(context).pop();
      }
    } catch (e) {
      Navigator.pop(context);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        errorBag.add(e.response);
        
        print(errorBag);
        alertDialog(context, errorBag.toString().substring(29, 55),
            status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,theme: ThemeData(
    useMaterial3: false,),      home: Scaffold(
        appBar: AppBar(
          //backgroundColor: Color(0xfff1f1f1),
          elevation: 0,
          leading: Builder(
            builder: (BuildContext context) {
              return Container(
                height: 45,
                width: 45,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Image.asset('assets/images/app_icon.png'),
                ),
              );
            },
          ),
          title: const Text(
            'TEACHER ATTENDANCE',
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
                  value: 0,
                ),
              ],
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                Container(
                  color: Color(0xff0a5b9a),
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 10,
                        right: 10,
                        top: 15,
                        bottom: 15,
                      ),
                      child: Text(
                        _school_name,
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
                getHeader(),

                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                bottom: 10,
                              ),
                              child: Text(
                                'Name of Teacher',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            height: 45,
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                    width: 1.0, color: Color(0xff0a5b9a)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: DropdownButtonFormField<int>(
                                hint: Text('Select Teacher'),
                                value: _currentTeacherNames,
                                items: teacher_names.map((teacher) {
                                  return DropdownMenuItem(
                                    value: teacher.id,
                                    child: Text(
                                      '${teacher.first_name} ${teacher.last_name}',
                                      style: const TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) =>
                                    setState(() => _currentTeacherNames = val),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Present',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: DropdownButtonFormField<String>(
                            value: _currentPresents,
                            validator: _currentPresentsValidator,
                            items: presents.map((present) {
                              return DropdownMenuItem(
                                value: present,
                                child: Text(
                                  '$present',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (val) =>
                                setState(() => _currentPresents = val),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Punctual',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: DropdownButtonFormField<String>(
                            value: _currentPunctuals,
                            validator: _currentPunctualsValidator,
                            items: punctuals.map((punctual) {
                              return DropdownMenuItem(
                                value: punctual,
                                child: Text(
                                  '$punctual',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (val) =>
                                setState(() => _currentPunctuals = val),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Absent with permission',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: DropdownButtonFormField<String>(
                            value: _currentPermissions,
                            validator: _currentPermissionsValidator,
                            items: permissions.map((permission) {
                              return DropdownMenuItem(
                                value: permission,
                                child: Text(
                                  '$permission',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (val) =>
                                setState(() => _currentPermissions = val),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Absent (without permission)',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: DropdownButtonFormField<String>(
                            value: _currentWithoutPermissions,
                            validator: _currentWithoutPermissionsValidator,
                            items:
                                without_permissions.map((without_permission) {
                              return DropdownMenuItem(
                                value: without_permission,
                                child: Text(
                                  '$without_permission',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (val) => setState(
                                () => _currentWithoutPermissions = val),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Lesson Plan',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            height: 45,
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                    width: 1.0, color: Color(0xff0a5b9a)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: DropdownButtonFormField<String>(
                                value: _currentLessons,
                                items: lessons.map((lesson) {
                                  return DropdownMenuItem(
                                    value: lesson,
                                    child: Text(
                                      '$lesson',
                                      style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) =>
                                    setState(() => _currentLessons = val),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Exercises Given',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            height: 45,
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                    width: 1.0, color: Color(0xff0a5b9a)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: DropdownButtonFormField<String>(
                                value: _currentExercisesGiven,
                                validator: _currentExercisesGivenValidator,
                                items: exercises_given.map((exercises_given) {
                                  return DropdownMenuItem(
                                    value: exercises_given,
                                    child: Text(
                                      '$exercises_given',
                                      style: const TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) => setState(
                                    () => _currentExercisesGiven = val),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Exercises Marked',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: DropdownButtonFormField<String>(
                            validator: _currentExercisesMarkedValidator,
                            value: _currentExercisesMarked,
                            items: exercises_marked.map((exercises_marked) {
                              return DropdownMenuItem(
                                value: exercises_marked,
                                child: Text(
                                  '$exercises_marked',
                                  style: const TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (val) =>
                                setState(() => _currentExercisesMarked = val),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                //
                // Container(
                //   margin: EdgeInsets.only(
                //     right: 15,
                //     left: 15,
                //     top: 10,
                //     bottom: 15,
                //   ),
                //   color: Color(0xffe6e7e9),
                //   child: Container(
                //       alignment: Alignment.topLeft,
                //       child: const Padding(
                //         padding: EdgeInsets.only(
                //           left: 10,
                //           right: 20,
                //           top: 15,
                //           bottom: 15,
                //         ),
                //         child: Text(
                //           'Strands Covered',
                //           style: TextStyle(
                //             color: Color(0xff000000),
                //             fontSize: 16,
                //             fontWeight: FontWeight.w400,
                //           ),
                //         ),
                //       )),
                // ),
                //
                //

                Container(
                  margin: EdgeInsets.only(bottom: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Comment',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: EdgeInsets.only(left: 0),
                              child: TextFormField(
                                controller: _commentsController,
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: '',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    left: 15,
                    right: 5,
                    bottom: 50,
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                          bottom: 30,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Expanded(
                            //   child: Container(
                            //     margin: EdgeInsets.only(top: 40, right: 16),
                            //     child: ElevatedButton(
                            //       style: ElevatedButton.styleFrom(
                            //         backgroundColor:Colors.lightBlue,
                            //         minimumSize: Size(double.infinity, 52),
                            //         shape: RoundedRectangleBorder(
                            //           borderRadius: BorderRadius.circular(5.0),
                            //           side: BorderSide(color: Colors.lightBlue),
                            //         ),
                            //       ),
                            //       onPressed: _addEntry,
                            //       child: Padding(
                            //         padding: const EdgeInsets.all(5),
                            //         child: Text(
                            //           '+ Add Entry',
                            //           style: TextStyle(
                            //             color: Color(0xffffffff),
                            //             fontSize: 18,
                            //             fontWeight: FontWeight.w400,
                            //           ),
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            Expanded(
                              child: Container(
                                margin: EdgeInsets.only(top: 40, right: 16),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    // backgroundColor:Color(0xff00c66f),
                                    minimumSize: Size(double.infinity, 52),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                      side:
                                          BorderSide(color: Color(0xff00c66f)),
                                    ),
                                  ),
                                  onPressed: submit,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 8,
                                            right: 8,
                                            bottom: 8,
                                            left: 30),
                                        child: Text(
                                          'Submit',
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
                                        child: new Icon(
                                          Icons.reply,
                                          color: Color(0xffffffff),
                                          size: 30.0,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget getHeader() {
    return Container(
      margin: EdgeInsets.only(
        top: 30,
        left: 15,
        right: 5,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      child: Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      'Term $_current_term',
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                  Container(
                      child: Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      'Week $_currentTermWeeks',
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      child: Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      'Semester $_current_semester',
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                  Container(
                      child: Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      'Week $_currentSemesterWeeks',
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      child: Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      _current_year,
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                  SizedBox(
                    height: 35,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      child: Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      _currentTermlySessionDays == 0.toString()
                          ? '$_currentSemesterSessionDays Day(s)'
                          : "$_currentTermlySessionDays Day(s)",
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                  SizedBox(
                    height: 35,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
