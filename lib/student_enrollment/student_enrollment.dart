import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:flutter/services.dart';
import 'package:msrc/models/school_class.dart';
import 'package:msrc/set_week_details/set_week_details.dart';

import '../c.dart';
import '../store.dart'; // import this
import "../student_attendance/student_attendance.dart";

class StudentEnrollment extends StatefulWidget {
  const StudentEnrollment({Key? key}) : super(key: key);

  @override
  _StudentEnrollmentState createState() => _StudentEnrollmentState();
}

class _StudentEnrollmentState extends State<StudentEnrollment> {
  String _school_name = '';
  String _current_day = '';
  String _currentTermWeeks = '';
  String _current_term = '';

  String _currentSemesterWeeks = '';
  String _current_semester = '';
  String _current_year = '';
  String _currentSemesterSessionDays = '';
  String _currentTermlySessionDays = '';
  String _current_level = '';


  var loading = false;

  List errorBag = [];

  List<SchoolClass> _classes = [];

  List<List<List<TextEditingController>>> controllers = [];

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,theme: ThemeData(
    useMaterial3: false,),      home: Scaffold(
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
            'STUDENT ENROLLMENT',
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
              itemBuilder: (BuildContext context) =>
              <PopupMenuEntry>[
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
            ? const Center(child: CircularProgressIndicator())
            : showView(),
      ),
    );
  }

  init() async {
    var school = await Store.getSchool();
    var weekDetail = await Store.getCurrentWeekDetail();

    if (weekDetail['term_week'] == null ||
        weekDetail['sem_week'] == null ||
        weekDetail['year'] == null ||
        weekDetail['term_days'] == null ||
        weekDetail['sem_days'] == null) {
      await alertDialog(context, 'Please set weekly details');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SetWeekDetails()),
      );
    }

    var classes = await Store.getSchoolClasses();
    classes.sort((a, b) => a.id.compareTo(b.id));

    setState(() {
      _school_name = school.name;
      // _current_day = weekDetail['day']!;
      _current_term = weekDetail['term']!;
      _current_semester = weekDetail['sem']!;
      _current_year = weekDetail['year']!;
      _current_level = weekDetail['level']!;
      _currentTermWeeks = weekDetail['term_week']!;
      _currentSemesterWeeks = weekDetail['sem_week']!;
      _currentSemesterSessionDays = weekDetail['sem_days']!;
      _currentTermlySessionDays = weekDetail['term_days']!;

      print("--- TERM --$_currentTermlySessionDays");
      print("--- SEMESTER --$_currentSemesterSessionDays");

      if (_currentTermlySessionDays == 0.toString()) {
        print("CHECK1 ------- HERE --1");
        // _currentTermlySessionDays = _currentSemesterSessionDays;
      }

      if (_currentSemesterSessionDays == 0.toString()) {
        print("CHECK2 ------- HERE --2");
        // _currentSemesterSessionDays = _currentTermlySessionDays;
      }

      _classes = classes;

      print("CLASSES ----------------------- $_classes");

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
      }
    });
  }

  Widget showView() {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          children: <Widget>[
            Container(
              color: const Color(0xff0a5b9a),
              child: Container(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 10,
                      right: 10,
                      top: 15,
                      bottom: 15,
                    ),
                    child: Text(
                      _school_name,
                      style: const TextStyle(
                        color: Color(0xffffffff),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  )),
            ),
            Container(
              margin: const EdgeInsets.only(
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
                        child: Text(
                          'Special Need Enrolment',
                          style: TextStyle(
                            color: Color(0xff0a5b9a),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                  getHeader(),
                  ...getBody(special_needs),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                  top: 40, bottom: 20, left: 20, right: 20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  // backgroundColor:const Color(0xff00c66f),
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
                      child: Icon(
                        Icons.reply,
                        color: const Color(0xffffffff),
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
      margin: const EdgeInsets.only(
        bottom: 20,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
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
                          'Term $_current_term',
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      )),
                  Container(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 30),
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
                      )),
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
                      )),
                  Container(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 30),
                        child: Text(
                          'Week $_currentSemesterWeeks',
                          style: const TextStyle(
                            color: const Color(0xff000000),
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
                          'Stream',
                          style: TextStyle(
                            color: Color(0xff000000),
                            fontSize: 14,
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
              margin: const EdgeInsets.only(right: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 30),
                        child: Text(
                          "Year $_current_year",
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      )),
                  const SizedBox(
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
                    ),),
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
                          _currentTermlySessionDays == 0.toString()
                              ? '$_currentSemesterSessionDays Day(s)'
                              : "$_currentTermlySessionDays Day(s)",
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      )),
                  const SizedBox(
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
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> getBody(int type) {
    return _classes.map((schoolClass) {
      var index = _classes.indexOf(schoolClass);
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
                    color: const Color(0xff0a5b9a),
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
                        controller: controllers[type][index][STREAM],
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
                            fontWeight: FontWeight.w600,
                          ),
                        ),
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
                        controller: controllers[type][index][BOYS],
                        validator: (value) {
                          if (value != null && value.isEmpty) {
                            return "required";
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
                        controller: controllers[type][index][GIRLS],
                        validator: (value) {
                          if (value != null && value.isEmpty) {
                            return "required";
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
                            focusedBorder: const OutlineInputBorder(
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
    // if (!_formKey.currentState!.validate()) {
    //   await alertDialog(context, 'Invalid Data : Cross Check Values Entered');
    //   print("Invalid Input ----------------- SUBMIT STUDENT ATTENDANCE ");
    //   return;
    // }

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    //1
    List<Map<String, String>> preview = [];
    List<Map<String, String>> preview_new = [];

    preview.add({
      "Week number": _currentTermWeeks,
      "Semester week number": _currentSemesterWeeks,
      "Year": _current_year,
      "Term": _current_term,
      "Semester": _current_semester,
    });

    var _enrollmentData = [];

    var no_stream = [];
    var sp_stream = [];

    for (int i = 0; i < _classes.length; i++) {
      if (controllers[normal][i][STREAM].text == "" ||
          controllers[normal][i][BOYS].text == "" ||
          controllers[normal][i][GIRLS].text == "" ||
          controllers[special_needs][i][STREAM].text == "" ||
          controllers[special_needs][i][BOYS].text == "" ||
          controllers[special_needs][i][GIRLS].text == "") {
        print("HELLO------------------------ ${i}");
        await alertDialog(context, "All input fields are required");
        return;
      }
    }

    for (int i = 0; i < _classes.length; i++) {
      var n_stream = controllers[normal][i][STREAM].text;
      var boys = controllers[normal][i][BOYS].text;
      var girls = controllers[normal][i][GIRLS].text;

      var s_stream = controllers[special_needs][i][STREAM].text;
      var specialBoys = controllers[special_needs][i][BOYS].text;
      var specialGirls = controllers[special_needs][i][GIRLS].text;

      //2
      preview.add({
        'Grade': _classes[i].name,
        'Stream': n_stream,
        "Boys": boys,
        "Girls": girls,
        'Special Need Stream': s_stream,
        "Special need boys": specialBoys,
        "Special need girls": specialGirls
      });

      // print(
      //     "----------------------DATA DATA sending STREAM --------------${no_stream} ----------------${sp_stream}");
      // print(
      //     "----------------------DATA DATA assigning STREAM --------------${n_stream} ----------------${s_stream}");

      no_stream.add(n_stream);
      sp_stream.add(s_stream);

      _enrollmentData.add(
        {
          "class_id": _classes[i].id,
          "special_needs": {
            "stream": s_stream == '' ? 0 : s_stream,
            "boys": boys == '' ? 0 : specialBoys,
            "girls": girls == '' ? 0 : specialGirls
          },
          "normal": {
            "stream": n_stream == '' ? 0 : n_stream,
            "boys": boys == '' ? 0 : boys,
            "girls": girls == '' ? 0 : girls
          }
        },
      );
    }

    // if(){
    //
    // }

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
        "enrolment_data": _enrollmentData
      };

      print("RESPONSE DATA BEFORE SUBMISSION -------- $body ");


      var res =
      await dio.post("$BASE_URL/enrolment", data: body, options: options);
      // Navigator.pop(context);
      print("RESPONSE DATA AFTER-------- ${res}");

      print("--CHECK1-----------${no_stream} ---");
      print("--CHECK2-----------${sp_stream} ---");

      // if(!res.data["success"]){
      //
      // }

      if (res.data['success']) {
        await alertDialog(context, 'Student Enrolment Created Successfully');
        Navigator.pop(context);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                StudentAttendance(
                    enrollmentData: _enrollmentData,
                    n_stream: no_stream,
                    s_stream: sp_stream),
          ),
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

        print("CHECKING FOR DATA ALREADY EXISTS");

        if (!e.response?.data["success"] &&
            e.response?.data['message'] ==
                "Records with this term and year already exits") {
          print("DATA ALREADY EXISTS = TRUE");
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

            var res = await dio.get(
                "$BASE_URL/school/enrolments/${user
                    .scopeId}?term=$_current_term&year=$_current_year&week_number=$_currentTermWeeks&semester=$_current_semester&semester_week_number=$_currentSemesterWeeks",
                options: options);

            print("RESPONSE DATA AFTER-------- ${res}");
            if (res.data['success']) {
              var _recordId = res.data["data"][0]["id"];
              var _enrollment_data_response =
              res.data['data'][0]["enrolment_data"];
              print("SUCCESS");
              print("RESPONSE DATA HERE ------------ ${res.data}");
              print(
                  "RESPONSE ENROLMENT DATA ------------ ${res
                      .data['data'][0]["enrolment_data"]}");
              var week_number = res.data['data'][0]["week_number"].toString();
              var semester_week_number = res
                  .data['data'][0]["semester_week_number"].toString();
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
              print(
                  "week ${week_number}");
              print(
                  "sem week ${semester_week_number}");
              print("year ${year}");
              print("Term ${term}");
              print("Sem ${semester}");

              for (int i = 0;
              i < res.data['data'][0]["enrolment_data"].length;
              i++) {
                print("LEVEL SELECTED BY USER $_current_level ");

                if (_current_level == "KG" &&
                    (res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                        1 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            2)) {
                  print("DATA ALREADY EXISTS FOR THE LEVEL $_current_level");
                  for (int i = 0;
                  i < res.data['data'][0]["enrolment_data"].length;
                  i++) {
                    print("Before $i");
                    print(
                        "Before DATA LENGTH ${res
                            .data['data'][0]["enrolment_data"].length}");

                    var n_stream = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["stream"];
                    var boys = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["boys"];
                    var girls = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["girls"];

                    var s_stream = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["stream"];
                    var specialBoys = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["boys"];
                    var specialGirls = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["girls"];

                    //2
                    preview_new.add({
                      'Grade': _enrollment_data_response[i]["class_id"] ==
                          1
                          ? "KG1"
                          : _enrollment_data_response[i]["class_id"] ==
                          2
                          ? "KG2"
                          : _enrollment_data_response[i]["class_id"] == 3
                          ? "B1"
                          : _enrollment_data_response[i]["class_id"] == 4
                          ? "B2"
                          : _enrollment_data_response[i]["class_id"] == 5
                          ? "B3"
                          : _enrollment_data_response[i]["class_id"] == 6
                          ? "B4"
                          : _enrollment_data_response[i]["class_id"] == 7
                          ? "B5"
                          : _enrollment_data_response[i]["class_id"] == 8
                          ? "B6"
                          : _enrollment_data_response[i]["class_id"] == 9
                          ? "B7"
                          : _enrollment_data_response[i]["class_id"] == 10
                          ? "B8"
                          : _enrollment_data_response[i]["class_id"] == 11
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

                  // alertDialog(
                  //     context, "Data already exists for the selected level, KG",
                  //     status: 'Error');
                  return;
                } else if (_current_level == "PRIMARY" &&
                    (res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                        3 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            4 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            5 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            6 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            7 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            8)) {
                  print("DATA ALREADY EXISTS FOR THE LEVEL $_current_level");

                  for (int i = 0;
                  i < res.data['data'][0]["enrolment_data"].length;
                  i++) {
                    print("Before $i");
                    print(
                        "Before DATA LENGTH ${res
                            .data['data'][0]["enrolment_data"].length}");

                    var n_stream = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["stream"];
                    var boys = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["boys"];
                    var girls = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["girls"];

                    var s_stream = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["stream"];
                    var specialBoys = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["boys"];
                    var specialGirls = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["girls"];

                    //2
                    preview_new.add({
                      'Grade': _enrollment_data_response[i]["class_id"] ==
                          1
                          ? "KG1"
                          : _enrollment_data_response[i]["class_id"] ==
                          2
                          ? "KG2"
                          : _enrollment_data_response[i]["class_id"] == 3
                          ? "B1"
                          : _enrollment_data_response[i]["class_id"] == 4
                          ? "B2"
                          : _enrollment_data_response[i]["class_id"] == 5
                          ? "B3"
                          : _enrollment_data_response[i]["class_id"] == 6
                          ? "B4"
                          : _enrollment_data_response[i]["class_id"] == 7
                          ? "B5"
                          : _enrollment_data_response[i]["class_id"] == 8
                          ? "B6"
                          : _enrollment_data_response[i]["class_id"] == 9
                          ? "B7"
                          : _enrollment_data_response[i]["class_id"] == 10
                          ? "B8"
                          : _enrollment_data_response[i]["class_id"] == 11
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
                } else if (_current_level == "JHS" &&
                    (res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                        9 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            10 ||
                        res.data['data'][0]["enrolment_data"][i]["class_id"] ==
                            11)) {
                  print("DATA ALREADY EXISTS FOR THE LEVEL $_current_level");
                  print(
                      "DATA ALREADY EXISTS FOR THE LEVEL ${res
                          .data['data'][0]["enrolment_data"]}");

                  for (int i = 0;
                  i < res.data['data'][0]["enrolment_data"].length;
                  i++) {
                    print("Before $i");
                    print(
                        "Before DATA LENGTH ${res
                            .data['data'][0]["enrolment_data"].length}");

                    var n_stream = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["stream"];
                    var boys = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["boys"];
                    var girls = res.data['data'][0]["enrolment_data"][i]
                    ["normal"]["girls"];

                    var s_stream = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["stream"];
                    var specialBoys = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["boys"];
                    var specialGirls = res.data['data'][0]["enrolment_data"][i]
                    ["special_needs"]["girls"];

                    //2
                    preview_new.add({
                      'Grade': _enrollment_data_response[i]["class_id"] ==
                          1
                          ? "KG1"
                          : _enrollment_data_response[i]["class_id"] ==
                          2
                          ? "KG2"
                          : _enrollment_data_response[i]["class_id"] == 3
                          ? "B1"
                          : _enrollment_data_response[i]["class_id"] == 4
                          ? "B2"
                          : _enrollment_data_response[i]["class_id"] == 5
                          ? "B3"
                          : _enrollment_data_response[i]["class_id"] == 6
                          ? "B4"
                          : _enrollment_data_response[i]["class_id"] == 7
                          ? "B5"
                          : _enrollment_data_response[i]["class_id"] == 8
                          ? "B6"
                          : _enrollment_data_response[i]["class_id"] == 9
                          ? "B7"
                          : _enrollment_data_response[i]["class_id"] == 10
                          ? "B8"
                          : _enrollment_data_response[i]["class_id"] == 11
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

                print(
                    "RESPONSE ENROLMENT DATA CLASS ID ------------ ${res
                        .data['data'][0]["enrolment_data"][i]["class_id"]}");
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

                var headers = {
                  "authorization": "Bearer $token",
                  "accept": "application/json"
                };

                var options = Options(headers: headers);

                print("LENGTH ---------${_enrollment_data_response.length}");

                for (int i = 0; i < _enrollment_data_response.length; i++) {
                  print("I ----- ${_enrollment_data_response[i]}");
                  _enrollmentData.add(_enrollment_data_response[i]);
                }

                print("BEFORE BODY");

                var body = {
                  "week_number": _currentTermWeeks,
                  "semester_week_number": _currentSemesterWeeks,
                  "year": _current_year,
                  "term": _current_term,
                  "semester": _current_semester,
                  "enrolment_data": _enrollmentData
                };

                print("AFTER BODY");



                var res = await dio.post("$BASE_URL/enrolment/$_recordId",
                    data: body, options: options);

                print("AFTER REQUEST HERE");

                print("REQUEST RES ---- ${res}");
                if (res.data['success']) {
                  await alertDialog(
                      context, 'Student Enrolment Created Successfully');
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          StudentAttendance(
                              enrollmentData: _enrollmentData,
                              n_stream: no_stream,
                              s_stream: sp_stream),
                    ),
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

                  print(e.response?.data);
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
              print(e.response?.data);
              print(e.response?.data['message']);

              alertDialog(context, errorMessage, status: 'Error');
            }
          }

          setState(() {
            loading = false;
          });
          return;
        }

        print(e.response?.data);
        print(e.response?.data['message']);

        alertDialog(context, errorMessage, status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }
}

// Navigator.pushReplacement(
//   context,
//   MaterialPageRoute(
//     builder: (context) => StudentAttendance(
//         enrollmentData: _enrollmentData,
//         n_stream: no_stream,
//         s_stream: sp_stream),
//   ),
// );
