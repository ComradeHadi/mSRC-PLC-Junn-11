import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:flutter/services.dart';
import 'package:msrc/models/school_class.dart';
import 'package:msrc/set_week_details/set_week_details.dart';

import '../c.dart';
import '../store.dart'; // import this
import "../teacher_attendance/teacher_attendance.dart";

class StudentAttendance extends StatefulWidget {
  final List<dynamic> enrollmentData;
  final n_stream;
  final s_stream;

  const StudentAttendance(
      {Key? key,
      required this.enrollmentData,
      required this.n_stream,
      required this.s_stream})
      : super(key: key);

  @override
  _StudentAttendanceState createState() => _StudentAttendanceState();
}

class _StudentAttendanceState extends State<StudentAttendance> {
  String _school_name = '';

  String _current_day = '';
  String _currentTermWeeks = '';
  String _current_term = '';

  String _currentSemesterWeeks = '';
  String _current_semester = '';
  String _current_year = '';

  String _currentSemesterSessionDays = '';
  String _currentTermlySessionDays = '';

  var loading = false;

  List errorBag = [];

  List<SchoolClass> _classes = [];

  List<List<List<TextEditingController>>> controllers = [];

  // List<List<List<TextEditingController>>> controllers2 = [];

  final _formKey = GlobalKey<FormState>();

  String _current_level = '';

  @override
  void initState() {
    // _fetchEnrollments();
    init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("------------DATA ${widget.enrollmentData}");
    return MaterialApp(
      debugShowCheckedModeBanner: false,theme: ThemeData(
    useMaterial3: false,),      home: Scaffold(
        appBar: AppBar(
          // //backgroundColor: Color(0xfff1f1f1),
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
            'STUDENT ATTENDANCE',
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
        body: _classes.isEmpty
            ? Center(
                child: CircularProgressIndicator(),
              )
            : showView(),
      ),
    );
  }

  init() async {
    var weekDetail = await Store.getCurrentWeekDetail();
    var school = await Store.getSchool();

    print("-------------------${widget.enrollmentData}------------");

    if (weekDetail['term_week'] == null ||
        weekDetail['sem_week'] == null ||
        weekDetail['year'] == null ||
        weekDetail['term_days'] == null ||
        weekDetail['sem_days'] == null) {
      await alertDialog(context, 'Please set weekly details');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SetWeekDetails()),
      );
    }

    var classes = await Store.getSchoolClasses();
    classes.sort((a, b) => a.id.compareTo(b.id));

    setState(() {
      _school_name = school.name;

      _current_day = weekDetail['day']!;
      _current_term = weekDetail['term']!;
      _current_semester = weekDetail['sem']!;
      _current_year = weekDetail['year']!;

      _currentTermWeeks = weekDetail['term_week']!;
      _currentSemesterWeeks = weekDetail['sem_week']!;
      _current_level = weekDetail['level']!;
      _currentSemesterSessionDays = weekDetail['sem_days']!;
      _currentTermlySessionDays = weekDetail['term_days']!;

      _classes = classes;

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

      print("CLASSES ----------------------- $_classes");
      print("CURRENT LEVEL ----------------------- $_current_level");

      if (_current_level == "KG") {
        _classes = _classes.sublist(0, 2);
      } else if (_current_level == "PRIMARY") {
        _classes = _classes.sublist(2, 8);
      } else if (_current_level == "JHS") {
        _classes = _classes.sublist(8, 11);
      }

      for (int j = 0; j <= 1; j++) {
        List<List<TextEditingController>> list2 = [];
        for (int i = 0; i <= _classes.length; i++) {
          List<TextEditingController> list = [];
          list.insert(STREAM, TextEditingController());
          list.insert(BOYS, TextEditingController());
          list.insert(GIRLS, TextEditingController());
          list2.insert(i, list);
        }

        controllers.insert(j, list2);
        controllers.insert(j, list2);
      }

      // for (int j = 0; j <= 1; j++) {
      //   List<List<TextEditingController>> list3 = [];
      //   for (int i = 0; i <= widget.enrollmentData.length; i++) {
      //     List<TextEditingController> list1 = [];
      //     list1.insert(STREAM, TextEditingController());
      //     list1.insert(BOYS, TextEditingController());
      //     list1.insert(GIRLS, TextEditingController());
      //     list3.insert(i, list1);
      //   }
      //
      //   controllers2.insert(j, list3);
      //   controllers2.insert(j, list3);
      // }

      // print("---CONTROLLERS2---------${controllers2[0]}-----CONTROLLER");
    });
  }

  void _fetchEnrollments() async {
    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();
    try {
      var res = await dio.get("$BASE_URL/enrollments", options: options);

      if (res.data['success']) {
        print(res.data['data']);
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
        alertDialog(context, errorBag.toString(), status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

  Widget showView() {
    return SingleChildScrollView(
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
                  )),
            ),
            Container(
              margin: EdgeInsets.only(
                top: 30,
                left: 15,
                right: 5,
              ),
              child: Column(
                children: [
                  getHeader(),
                  ...getBody(normal),
                  Container(
                    child: Container(
                        alignment: Alignment.topLeft,
                        child: const Padding(
                          padding: EdgeInsets.only(
                            right: 10,
                            top: 15,
                            bottom: 30,
                          ),
                          child: const Text(
                            'Special Need Attendance',
                            style: TextStyle(
                              color: Color(0xff0a5b9a),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        )),
                  ),
                  getHeader(),
                  ...getBody(special_needs),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 40, bottom: 20, left: 20, right: 20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  // backgroundColor:Color(0xff00c66f),
                  minimumSize: Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    side: BorderSide(color: Color(0xff00c66f)),
                  ),
                ),
                onPressed: submit,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                          top: 8, right: 8, bottom: 8, left: 130),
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
          ],
        ),
      ),
    );
  }

  Widget getHeader({stream}) {
    return Container(
      margin: EdgeInsets.only(
        bottom: 20,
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
                      style: const TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                  Container(
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 0,
                      ),
                      child: Text(
                        'Grade',
                        style: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(right: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: Text(
                        'Semester $_current_semester',
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 30),
                      child: Text(
                        'Week $_currentSemesterWeeks',
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 0,
                      ),
                      child: Text(
                        'Stream',
                        style: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(right: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: Text(
                        _current_year,
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 35,
                  ),
                  Container(
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 0,
                      ),
                      child: Text(
                        'Boys',
                        style: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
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
                      padding: const EdgeInsets.only(bottom: 30),
                      child: Text(
                        _currentTermlySessionDays == 0.toString()
                            ? '$_currentSemesterSessionDays Day(s)'
                            : "$_currentTermlySessionDays Day(s)",
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 35,
                  ),
                  Container(
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 0,
                      ),
                      child: Text(
                        'Girls',
                        style: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> getBody(int type) {
    print("----------------${_classes}-----------------");
    return _classes.map((schoolClass) {
      var index = _classes.indexOf(schoolClass);
      var _enrollmentData = widget.enrollmentData;
      // print(
      //     "--------ENROLLMENT----------${_enrollmentData[index][type == 0 ? 'normal' : 'special_needs']['stream']}----------------");
      return Container(
        margin: const EdgeInsets.only(
          bottom: 20,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(right: 15),
                child: Container(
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
                      schoolClass.name,
                      style: const TextStyle(
                        color: Color(0xffffffff),
                        fontStyle: FontStyle.italic,
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(right: 15),
                child: Container(
                  alignment: Alignment.center,
                  child: Container(
                    height: 45,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: TextFormField(
                        initialValue: _enrollmentData.isNotEmpty
                            ? _enrollmentData[index]
                                        [type == 0 ? 'normal' : 'special_needs']
                                    ['stream']
                                .toString()
                            : null,
                        controller: _enrollmentData.isEmpty
                            ? controllers[type][index][STREAM]
                            : null,
                        //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp('[.,-]'))
                        ],
                        textAlign: TextAlign.center,
                        decoration: const InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            hintText: ' ',
                            hintStyle: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 16,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 15),
                child: Container(
                  alignment: Alignment.center,
                  child: Container(
                    child: Padding(
                      padding: EdgeInsets.only(left: 0),
                      child: TextFormField(
                        controller: controllers[type][index][BOYS],

                        validator: (value) {
                          // print("${(_enrollmentData[index][type == 0 ? 'normal' : 'special_needs']['stream'])}-----------MY DATA");
                          // if (int.parse(_enrollmentData[index][type == 0 ? 'normal' : 'special_needs']['stream']) == 0) {
                          //   return null;
                          // }
                          if ((_enrollmentData.isNotEmpty) &&
                              (_enrollmentData[index]
                                      [type == 0
                                          ? 'normal'
                                          : 'special_needs'][''
                                      'stream'] !=
                                  0) &&
                              (int.parse(_enrollmentData[index][type == 0
                                          ? 'normal'
                                          : 'special_needs']['boys']) *
                                      (int.parse(_current_day)) <
                                  ((int.parse(
                                      controllers[type][index][BOYS].text))))) {
                            return "invalid";
                          }

                          // print( int.parse((_enrollmentData[index]
                          // [type == 0 ? 'normal' : 'special_needs']['boys'])  ) * 2);

                          // if(_enrollmentData.isNotEmpty){
                          //   if( ((_enrollmentData[index]
                          //   [type == 0 ? 'normal' : 'special_needs']['boys']) * (int.parse(_current_day)) !=
                          //       ((int.tryParse(controllers[type][index][BOYS].text) ) ))){
                          //     return "Invalid input";
                          //   }
                          // }
                        },
                        //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp('[.,-]'))
                        ],
                        textAlign: TextAlign.center,
                        decoration: const InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xff0a5b9a)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xff0a5b9a)),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xff0a5b9a)),
                          ),
                          hintText: ' ',
                          hintStyle: TextStyle(
                              color: Color(0xff000000),
                              fontSize: 16,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 15),
                child: Container(
                  alignment: Alignment.center,
                  child: Container(
                    child: Padding(
                      padding: EdgeInsets.only(left: 0),
                      child: TextFormField(
                        controller: controllers[type][index][GIRLS],
                        validator: (value) {
                          // if(_enrollmentData.isNotEmpty){
                          //   if (_enrollmentData[index]
                          //   [type == 0 ? 'normal' : 'special_needs'][''
                          //       'stream'] != 0) {
                          //     return "required";
                          //   }
                          // }
                          //
                          // if(_enrollmentData.isNotEmpty){
                          //   if( (_enrollmentData[index]
                          //   [type == 0 ? 'normal' : 'special_needs']['girls']) * (int.parse(_current_day)) !=
                          //       ((int.tryParse(controllers[type][index][GIRLS].text) ) )){
                          //     return "Invalid input";
                          //   }
                          // }

                          // print("${int.parse(_enrollmentData[index][type == 0 ? 'normal' : 'special_needs']['stream'])}-----------MY DATA");
                          // if (int.parse(_enrollmentData[index][type == 0 ? 'normal' : 'special_needs']['stream']) == 0) {
                          //   return null;
                          // }
                          if ((_enrollmentData.isNotEmpty) &&
                              (_enrollmentData[index][type == 0
                                      ? 'normal'
                                      : 'special_needs']['stream'] !=
                                  0) &&
                              (int.parse(_enrollmentData[index][type == 0
                                          ? 'normal'
                                          : 'special_needs']['girls']) *
                                      (int.parse(_current_day)) <
                                  ((int.parse(controllers[type][index][GIRLS]
                                      .text))))) {
                            return "invalid";
                          }
                        },
                        //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp('[.,-]'))
                        ],
                        textAlign: TextAlign.center,
                        decoration: const InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            hintText: ' ',
                            hintStyle: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 16,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  void submit() async {
    errorBag.clear();

    if (!_formKey.currentState!.validate()) {
      await alertDialog(
          context, 'Invalid data . Please cross check values entered . ');
      print("Invalid Input ----------------- SUBMIT STUDENT ATTENDANCE ");
      return;
    }

    for (int i = 0; i < _classes.length; i++) {
      if (widget.n_stream.isEmpty || widget.s_stream.isEmpty) {
        // await alertDialog(context, "Please make sure enrolment data is entered before trying to submit attendance data.");
        // return;
      }
    }

    for (int i = 0; i < _classes.length; i++) {
      if (widget.enrollmentData.isNotEmpty) {
        if (widget.n_stream[i].isEmpty ||
            controllers[normal][i][BOYS].text.isEmpty ||
            controllers[normal][i][GIRLS].text.isEmpty ||
            widget.s_stream[i].isEmpty ||
            controllers[special_needs][i][BOYS].text.isEmpty ||
            controllers[special_needs][i][GIRLS].text.isEmpty) {
          print("HELLO------------------------ ${i}");
          await alertDialog(context, "All input fields are required");
          return;
        }
      } else {
        print("I am Empty");
        if (controllers[normal][i][STREAM].text.isEmpty ||
            controllers[normal][i][BOYS].text.isEmpty ||
            controllers[normal][i][GIRLS].text.isEmpty ||
            controllers[special_needs][i][STREAM].text.isEmpty ||
            controllers[special_needs][i][BOYS].text.isEmpty ||
            controllers[special_needs][i][GIRLS].text.isEmpty) {
          print("HELLO------------------------ ${i}");
          await alertDialog(context, "All input fields are required");
          return;
        }
      }
    }

    //1 OUTSIDE LOOP
    List<Map<String, String>> preview = [];
    List<Map<String, String>> preview_new = [];

    preview.add({
      "Week number": _currentTermWeeks,
      "Semester week number": _currentSemesterWeeks,
      "Year": _current_year,
      "Term": _current_term,
      "Semester": _current_semester,
    });

    var attendanceData = [];

    for (int i = 0; i < _classes.length; i++) {
      var stream;
      var boys;
      var girls;
      var specialStream;
      var specialBoys;
      var specialGirls;

      if (widget.enrollmentData.isNotEmpty) {
        stream = widget.n_stream[i];
        boys = controllers[normal][i][BOYS].text;
        girls = controllers[normal][i][GIRLS].text;

        specialStream = widget.s_stream[i];
        specialBoys = controllers[special_needs][i][BOYS].text;
        specialGirls = controllers[special_needs][i][GIRLS].text;

        print("--CHECK-----------${widget.n_stream[i]} ---");
        print("--CHECK-----------${widget.s_stream[i]} ---");
      } else {
        stream = controllers[normal][i][STREAM].text;
        boys = controllers[normal][i][BOYS].text;
        girls = controllers[normal][i][GIRLS].text;

        specialStream = controllers[special_needs][i][STREAM].text;
        specialBoys = controllers[special_needs][i][BOYS].text;
        specialGirls = controllers[special_needs][i][GIRLS].text;
      }
      //2 INSIDE LOOP
      preview.add({
        'Grade': _classes[i].name,
        'Stream': stream,
        "Boys": boys,
        "Girls": girls,
        "Special stream": specialStream,
        "Special need boys": specialBoys,
        "Special need girls": specialGirls
      });

      print(
          "-------------------stream --------------- ${widget.s_stream} ------------------- ${widget.n_stream}");

      attendanceData.add(
        {
          "class_id": _classes[i].id,
          "special_needs": {
            "stream": specialStream,
            "boys": specialBoys,
            "girls": specialGirls
          },
          "normal": {"stream": stream, "boys": boys, "girls": girls}
        },
      );
    }

    print("ATTENDANCE DATA--------------$attendanceData--------------------");

    //3 SHOW DIALOG
    var result = await previewDialog(context, preview);

    //4
    if (!result) {
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);
    var dio = Store.dioRun();

    try {
      var token = await Store.getToken();
      var user = await Store.getUser();

      var headers = {
        "authorization": "Bearer $token",
        "accept": "application/json"
      };

      var options = Options(headers: headers);

      var body = {
        "week_number": _currentTermWeeks,
        "semester_week_number": _currentSemesterWeeks,
        "year": _current_year,
        "term": _current_term,
        "semester": _current_semester,
        "attendance_data": attendanceData
      };

      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => TeacherAttendance()),
      // );

      var res = await dio.post("$BASE_URL/student-attendance",
          data: body, options: options);
      // Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'Student Attendance Created Successfully');
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => TeacherAttendance()),
        );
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
        String errorMessage = e.response?.data['message'];

        if (!e.response?.data["success"] &&
            e.response?.data['message'] == "This Record already exist") {
          print("BWOOY");
          setState(() {
            loading = true;
          });

          showLoaderDialog(context);

          var dio = Store.dioRun();

          try {
            var token = await Store.getToken();
            var user = await Store.getUser();

            var headers = {
              "authorization": "Bearer $token",
              "accept": "application/json"
            };

            var options = Options(headers: headers);

            // /school/student-attendance/1?term=3&year=2022

            var res = await dio.get(
                "$BASE_URL/school/student-attendance/${user.scopeId}?term=$_current_term&year=$_current_year&week_number=$_currentTermWeeks&semester_week_number=$_currentSemesterWeeks&semester=$_current_semester",
                options: options);
            // Navigator.pop(context);
            if (res.data['success']) {
              var _recordId = res.data["data"][0]["id"];
              var _attendance_data_response =
                  res.data['data'][0]["attendance_data"];
              print("SUCCESS");
              print("RESPONSE DATA ------------ ${res.data}");

              print(
                  "RESPONSE ATTENDANCE DATA ------------ ${res.data['data'][0]["attendance_data"]}");

              var week_number = res.data['data'][0]["week_number"].toString();
              var semester_week_number =
                  res.data['data'][0]["semester_week_number"].toString();
              var year = res.data['data'][0]["year"].toString();
              var term = res.data['data'][0]["term"].toString();
              var semester = res.data['data'][0]["semester"].toString();

              print("Before preview add");

              // preview.clear();

              // preview_new.add({
              //   "Week number": week_number,
              //   "Semester week number": semester_week_number,
              //   "Year": year,
              //   "Term": term,
              //   "Semester": semester,
              // });

              preview_new.add({
                "Week number": week_number,
                "Semester week number": semester_week_number,
                "Year": year,
                "Term": term,
                "Semester": semester,
              });
              //
              print("NEW PREVIEW SNAPSHOT $preview_new");
              print("week ${week_number}");
              print("sem week ${semester_week_number}");
              print("year ${year}");
              print("Term ${term}");
              print("Sem ${semester}");

              for (int i = 0;
                  i < res.data['data'][0]["attendance_data"].length;
                  i++) {
                print("LEVEL SELECTED BY USER $_current_level ");

                if (_current_level == "KG" &&
                    (res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            1 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            2)) {
                  print("DATA ALREADY EXISTS FOR THE LEVEL $_current_level");

                  for (int i = 0;
                      i < res.data['data'][0]["attendance_data"].length;
                      i++) {
                    print("Before $i");
                    print(
                        "Before DATA LENGTH ${res.data['data'][0]["attendance_data"].length}");

                    var n_stream = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["stream"];
                    var boys = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["boys"];
                    var girls = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["girls"];

                    var s_stream = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["stream"];
                    var specialBoys = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["boys"];
                    var specialGirls = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["girls"];

                    //2
                    preview_new.add({
                      'Grade': _attendance_data_response[i]["class_id"] == 1
                          ? "KG1"
                          : _attendance_data_response[i]["class_id"] == 2
                              ? "KG2"
                              : _attendance_data_response[i]["class_id"] == 3
                                  ? "B1"
                                  : _attendance_data_response[i]["class_id"] ==
                                          4
                                      ? "B2"
                                      : _attendance_data_response[i]
                                                  ["class_id"] ==
                                              5
                                          ? "B3"
                                          : _attendance_data_response[i]
                                                      ["class_id"] ==
                                                  6
                                              ? "B4"
                                              : _attendance_data_response[i]
                                                          ["class_id"] ==
                                                      7
                                                  ? "B5"
                                                  : _attendance_data_response[i]
                                                              ["class_id"] ==
                                                          8
                                                      ? "B6"
                                                      : _attendance_data_response[
                                                                      i][
                                                                  "class_id"] ==
                                                              9
                                                          ? "B7"
                                                          : _attendance_data_response[
                                                                          i][
                                                                      "class_id"] ==
                                                                  10
                                                              ? "B8"
                                                              : _attendance_data_response[i]
                                                                          ["class_id"] ==
                                                                      11
                                                                  ? "B9"
                                                                  : "",
                      'Stream': n_stream,
                      "Boys": boys,
                      "Girls": girls,
                      'Special Need Stream': s_stream,
                      "Special need boys": specialBoys,
                      "Special need girls": specialGirls
                    });
                  }

                  print("HERE BEFORE DATA PREVIEW");

                  print("PREVIEW LIST $preview_new");

                  await previewDialog2(context, preview_new);

                  print("HERE AFTER DATA PREVIEW");

                  Navigator.of(context).pop();
                  // alertDialog(context,
                  //     "Data already exists for the selected level, KG . ",
                  //     status: 'Error');
                  return;
                }

                if (_current_level == "PRIMARY") {
                  print(
                      "HELLO ------------------------------ HERE PRIMARY--------------");
                }

                if (_current_level == "PRIMARY" &&
                    (res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            3 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            4 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            5 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            6 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            7 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            8)) {
                  print(
                      "HELLO ------------------------------ HERE PRIMARY--------------");
                  print("DATA ALREADY EXISTS FOR THE LEVEL $_current_level");

                  for (int i = 0;
                      i < res.data['data'][0]["attendance_data"].length;
                      i++) {
                    print("Before $i");
                    print(
                        "Before DATA LENGTH ${res.data['data'][0]["attendance_data"].length}");

                    var n_stream = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["stream"];
                    var boys = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["boys"];
                    var girls = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["girls"];

                    var s_stream = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["stream"];
                    var specialBoys = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["boys"];
                    var specialGirls = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["girls"];

                    //2
                    preview_new.add({
                      'Grade': _attendance_data_response[i]["class_id"] == 1
                          ? "KG1"
                          : _attendance_data_response[i]["class_id"] == 2
                              ? "KG2"
                              : _attendance_data_response[i]["class_id"] == 3
                                  ? "B1"
                                  : _attendance_data_response[i]["class_id"] ==
                                          4
                                      ? "B2"
                                      : _attendance_data_response[i]
                                                  ["class_id"] ==
                                              5
                                          ? "B3"
                                          : _attendance_data_response[i]
                                                      ["class_id"] ==
                                                  6
                                              ? "B4"
                                              : _attendance_data_response[i]
                                                          ["class_id"] ==
                                                      7
                                                  ? "B5"
                                                  : _attendance_data_response[i]
                                                              ["class_id"] ==
                                                          8
                                                      ? "B6"
                                                      : _attendance_data_response[
                                                                      i][
                                                                  "class_id"] ==
                                                              9
                                                          ? "B7"
                                                          : _attendance_data_response[
                                                                          i][
                                                                      "class_id"] ==
                                                                  10
                                                              ? "B8"
                                                              : _attendance_data_response[i]
                                                                          ["class_id"] ==
                                                                      11
                                                                  ? "B9"
                                                                  : "",
                      'Stream': n_stream,
                      "Boys": boys,
                      "Girls": girls,
                      'Special Need Stream': s_stream,
                      "Special need boys": specialBoys,
                      "Special need girls": specialGirls
                    });
                  }

                  print("HERE BEFORE DATA PREVIEW");

                  await previewDialog2(context, preview_new);

                  print("HERE AFTER DATA PREVIEW");

                  Navigator.of(context).pop();
                  // alertDialog(context,
                  //     "Data already exists for the selected level, PRIMARY",
                  //     status: 'Error');
                  return;
                }
                if (_current_level == "JHS" &&
                    (res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            9 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            10 ||
                        res.data['data'][0]["attendance_data"][i]["class_id"] ==
                            11)) {
                  print("DATA ALREADY EXISTS FOR THE LEVEL $_current_level");

                  for (int i = 0;
                      i < res.data['data'][0]["attendance_data"].length;
                      i++) {
                    print("Before $i");
                    print(
                        "Before DATA LENGTH ${res.data['data'][0]["attendance_data"].length}");

                    var n_stream = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["stream"];
                    var boys = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["boys"];
                    var girls = res.data['data'][0]["attendance_data"][i]
                        ["normal"]["girls"];

                    var s_stream = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["stream"];
                    var specialBoys = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["boys"];
                    var specialGirls = res.data['data'][0]["attendance_data"][i]
                        ["special_needs"]["girls"];

                    //2
                    preview_new.add({
                      'Grade': _attendance_data_response[i]["class_id"] == 1
                          ? "KG1"
                          : _attendance_data_response[i]["class_id"] == 2
                              ? "KG2"
                              : _attendance_data_response[i]["class_id"] == 3
                                  ? "B1"
                                  : _attendance_data_response[i]["class_id"] ==
                                          4
                                      ? "B2"
                                      : _attendance_data_response[i]
                                                  ["class_id"] ==
                                              5
                                          ? "B3"
                                          : _attendance_data_response[i]
                                                      ["class_id"] ==
                                                  6
                                              ? "B4"
                                              : _attendance_data_response[i]
                                                          ["class_id"] ==
                                                      7
                                                  ? "B5"
                                                  : _attendance_data_response[i]
                                                              ["class_id"] ==
                                                          8
                                                      ? "B6"
                                                      : _attendance_data_response[
                                                                      i][
                                                                  "class_id"] ==
                                                              9
                                                          ? "B7"
                                                          : _attendance_data_response[
                                                                          i][
                                                                      "class_id"] ==
                                                                  10
                                                              ? "B8"
                                                              : _attendance_data_response[i]
                                                                          ["class_id"] ==
                                                                      11
                                                                  ? "B9"
                                                                  : "",
                      'Stream': n_stream,
                      "Boys": boys,
                      "Girls": girls,
                      'Special Need Stream': s_stream,
                      "Special need boys": specialBoys,
                      "Special need girls": specialGirls
                    });
                  }

                  print("HERE BEFORE DATA PREVIEW");

                  await previewDialog2(context, preview_new);

                  print("HERE AFTER DATA PREVIEW");
                  Navigator.of(context).pop();
                  // alertDialog(context,
                  //     "Data already exists for the selected level, JHS",
                  //     status: 'Error');
                  return;
                }
                // print(
                //     "RESPONSE ENROLMENT DATA CLASS ID ------------ ${res.data['data'][0]["enrolment_data"][i]["class_id"]}");
              }
              // print(
              //     "RESPONSE ENROLMENT DATA CLASS ID ------------ ${res.data['data'][0]["enrolment_data"][0]["class_id"]}");

              print("RECORD ID ------------ ${_recordId}");

              setState(() {
                loading = true;
              });

              showLoaderDialog(context);

              var dio = Store.dioRun();

              try {
                var token = await Store.getToken();
                var user = await Store.getUser();

                var headers = {
                  "authorization": "Bearer $token",
                  "accept": "application/json"
                };

                var options = Options(headers: headers);

                print("LENGTH ---------${_attendance_data_response.length}");

                for (int i = 0; i < _attendance_data_response.length; i++) {
                  print("I ----- ${_attendance_data_response[i]}");
                  attendanceData.add(_attendance_data_response[i]);
                }

                var body = {
                  "week_number": _currentTermWeeks,
                  "semester_week_number": _currentSemesterWeeks,
                  "year": _current_year,
                  "term": _current_term,
                  "semester": _current_semester,
                  "attendance_data": attendanceData
                };

                var res = await dio.post(
                  "$BASE_URL/student-attendance/$_recordId",
                  data: body,
                  options: options,
                );
                // Navigator.pop(context);
                if (res.data['success']) {
                  await alertDialog(
                      context, 'Student Attendance Created Successfully');
                  Navigator.of(context).pop();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => TeacherAttendance()),
                  );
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
                  String errorMessage = e.response?.data['message'];

                  print(e.response?.data['message']);

                  alertDialog(context, errorMessage, status: 'Error');
                }
              }

              setState(() {
                loading = false;
              });
              return;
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
              String errorMessage = e.response?.data['message'];
              print("-------------OUTPUT ----${e.response?.data['message']}");

              alertDialog(context, errorMessage, status: 'Error');
            }
          }

          setState(() {
            loading = false;
          });

          return;
        }

        print(e.response?.data['message']);

        alertDialog(context, errorMessage, status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }
}

// import "package:flutter/material.dart";
// import 'package:msrc/weekly_report/weekly_report.dart';
// import 'dart:math' as math; // import this
//
// class StudentAttendance extends StatefulWidget {
//   const StudentAttendance({ Key? key}) : super(key: key);
//
//   @override
//   _StudentAttendanceState createState() => _StudentAttendanceState();
//
// }
//
// class _StudentAttendanceState extends State<StudentAttendance> {
//
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: Scaffold(
//             appBar: AppBar(
//               //backgroundColor: Color(0xfff1f1f1),
//               elevation: 0,
//               leading: Builder(
//                 builder: (BuildContext context) {
//                   return Container(
//                     height:45,
//                     width:45,
//                     child: Padding(
//                       padding:  EdgeInsets.all(10),
//                       child: Image.asset('assets/images/app_icon.png'),
//
//                     ),
//                   );
//                 },
//               ),
//               title: const Text('STUDENT ATTENDANCE', style: TextStyle(color: Color(0xff000000), fontSize: 18,fontWeight: FontWeight.w400),),
//               actions: <Widget>[
//                 PopupMenuButton(
//                   icon:const Icon(
//                     Icons.more_vert_outlined,
//                     color: Color(0xffC6C6C6),
//                     size: 30.0,
//
//                   ),
//                   offset: Offset(0, kToolbarHeight),
//
//                   itemBuilder: (BuildContext context) => <PopupMenuEntry>[
//                     const PopupMenuItem(
//                       child:Padding(
//                         padding: EdgeInsets.only(left:8.0,right: 25),
//                         child: Text('Take a picture',style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.w400,),
//                         ),
//                       ),
//                     ),
//                     const PopupMenuDivider(),
//
//                     const PopupMenuItem(child: Padding(
//                       padding: EdgeInsets.only(left:8.0,right: 25),
//                       child: Text('Upload photo',style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.w400,),
//     ),
//                     )),
//
//                     const PopupMenuDivider(),
//
//                     const PopupMenuItem(child: Padding(
//                       padding: EdgeInsets.only(left:8.0,right: 25),
//                       child: Text('Retrieve data',style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.w400,),
//                       ),
//
//                     )),
//                   ],
//                 ),
//
//               ],
//             ),
//             body: SingleChildScrollView(
//                 child: Column(
//                   children: <Widget>[
//                     Container(
//                       color: Color(0xff0a5b9a),
//                       child: Container(
//                           alignment: Alignment.topLeft,
//                           child:const Padding(
//                             padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
//                             child: Text('KORI JUNIOR HIGH SCHOOL',style: TextStyle(color: Color(0xffffffff), fontSize: 16, fontWeight: FontWeight.w400,),),
//                           )
//                       ),
//                     ),
//                     Container(
//                       margin: EdgeInsets.only(top:30,left:15,right:5,),
//                       child: Column(
//                         children: [
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('Week 5',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Class',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('2nd Semester',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Stream',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('2014/2015',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Boys',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('5 Days',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Girls',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(5),
//                                           color: Color(0xff0a5b9a),
//                                         ),
//                                         alignment: Alignment.center,
//                                         child:const Padding(
//                                           padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
//                                           child: Text('Basic 7',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
//                                         )
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(5),
//                                           color: Color(0xff0a5b9a),
//                                         ),
//                                         alignment: Alignment.center,
//                                         child:const Padding(
//                                           padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
//                                           child: Text('Basic 8',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
//                                         )
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(5),
//                                           color: Color(0xff0a5b9a),
//                                         ),
//                                         alignment: Alignment.center,
//                                         child:const Padding(
//                                           padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
//                                           child: Text('Basic 9',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
//                                         )
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//
//                     Container(
//                       margin: EdgeInsets.only(top:30,left:15,right:5,),
//                       child: Column(
//                         children: [
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('Week 5',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Class',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('2nd Semester',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Stream',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('2014/2015',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Boys',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       crossAxisAlignment: CrossAxisAlignment.center,
//                                       children: [
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(bottom:30),
//                                               child: Text('5 Days',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                         Container(
//                                             child:const Padding(
//                                               padding: EdgeInsets.only(left:0,),
//                                               child: Text('Girls',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
//                                             )
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(5),
//                                           color: Color(0xff0a5b9a),
//                                         ),
//                                         alignment: Alignment.center,
//                                         child:const Padding(
//                                           padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
//                                           child: Text('Basic 7',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
//                                         )
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(5),
//                                           color: Color(0xff0a5b9a),
//                                         ),
//                                         alignment: Alignment.center,
//                                         child:const Padding(
//                                           padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
//                                           child: Text('Basic 8',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
//                                         )
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//                           Container(
//                             margin: EdgeInsets.only(bottom:20,),
//
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(5),
//                                           color: Color(0xff0a5b9a),
//                                         ),
//                                         alignment: Alignment.center,
//                                         child:const Padding(
//                                           padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
//                                           child: Text('Basic 9',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
//                                         )
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child:Container(
//                                     margin: EdgeInsets.only(right:15),
//
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Container(
//                                         height:45,
//                                         child: const Padding(
//                                           padding: EdgeInsets.only(left:0),
//                                           child: TextField(
//                                             keyboardType: TextInputType.text,
//                                             textAlign: TextAlign.center,
//                                             decoration: InputDecoration(
//
//                                                 enabledBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color: Color(0xff0a5b9a)),
//                                                 ),
//                                                 focusedBorder: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 border: OutlineInputBorder(
//                                                   borderSide: BorderSide(color:Color(0xff0a5b9a)),
//                                                 ),
//                                                 hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//
//                     Container(
//                       margin: EdgeInsets.only(top: 40,bottom: 20,left:20,right:20),
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor:Color(0xff00c66f),
//                           minimumSize: Size(double.infinity, 52),
//                           shape: RoundedRectangleBorder(
//                             borderRadius:  BorderRadius.circular(5.0),
//                             side: BorderSide(color: Color(0xff00c66f)),
//                           ),
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => WeeklyReport()),
//                           );
//                         },
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top:8,right:8,bottom:8,left:130),
//                               child: Text('Next',style: TextStyle(color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.w400,),),
//                             ),
//
//                             Transform(
//                               alignment: Alignment.center,
//                               transform: Matrix4.rotationY(math.pi),
//                               child: new Icon(
//                                 Icons.reply,
//                                 color: Color(0xffffffff),
//                                 size: 30.0,
//
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 )
//             )
//
//         )
//     );
//   }
// }
