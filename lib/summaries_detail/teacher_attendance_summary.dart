import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../c.dart';
import '../models/school_class.dart';
import '../models/teacher.dart';
import '../store.dart';

class TeacherAttendanceSummary extends StatefulWidget {
  final List<dynamic> data;

  // final String term;
  // final String semester;
  // final String year;

  TeacherAttendanceSummary({
    Key? key,
    required this.data,
    // required this.term, required this.semester, required this.year
  }) : super(key: key);

  @override
  State<TeacherAttendanceSummary> createState() =>
      _TeacherAttendanceSummaryState();
}

class _TeacherAttendanceSummaryState extends State<TeacherAttendanceSummary> {
  // List<Map<String,dynamic>> _summaryData = data;
  List<SchoolClass> _classes = [];
  List<Teacher> _teacher_names = [];
  var loading = false;
  List errorBag = [];

  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    var classes = await Store.getSchoolClasses();
    classes.sort((a, b) => a.id.compareTo(b.id));

    setState(() {
      _classes = classes;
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

        _teacher_names = Teacher.decode(jsonEncode(res.data['data']));

        // print(
        //     "----------${teacher_names.where((tN) => tN.id == _currentTeacherNames)}------------------");
        // _currentTeacherNames = teacher_names[0].id;
      }
    } catch (e) {
      print(e);
      _teacher_names = await Store.getTeachers();
      // _currentTeacherNames = teacher_names[0].id;
      // print(
      //     "----------${_teacher_names.map((t_n) => print(t_n))} ------------------");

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

  @override
  Widget build(BuildContext context) {
    print("---------------${widget.data}--------------");

    return Scaffold(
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
          'Teacher Attendance Summary',
          style: TextStyle(
              color: Color(0xff3e3956),
              fontSize: 20,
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

      body: widget.data.isEmpty
          ? Container(
              width: double.infinity,
              alignment: Alignment.center,
              child: const Text(
                "No Teacher Attendance Data Found.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
            )


        : ListView.builder(
              itemCount: widget.data.length,
              itemBuilder: (ctx, i) => Container(
                child: Column(
                  children: <Widget>[
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: const BoxDecoration(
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
                                "Teacher ${i + 1}",
                                style: const TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 15),
                            child: Container(
                              color: const Color(0xffe2f2f2),
                              alignment: Alignment.topLeft,
                              child: const Padding(
                                padding: EdgeInsets.only(
                                  left: 10,
                                  right: 10,
                                ),
                                child: Text(
                                  'Name of Teacher',
                                  style: TextStyle(
                                    color: Color(0xff0a5b9a),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Container(
                              alignment: Alignment.topLeft,
                              child: Container(
                                child: const Padding(
                                  padding: EdgeInsets.all(0),
                                  child: Text(
                                    "Teacher Name",
                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                    ),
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
                              color: const Color(0xffe2f2f2),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: Text(
                                "${widget.data[i]['days_present'].toString()} Days",
                                style: const TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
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
                              color: const Color(0xffe2f2f2),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: Text(
                                "${widget.data[i]['days_punctual'].toString()} Days",
                                style: const TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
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
                              color: const Color(0xffe2f2f2),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: Text(
                                "${widget.data[i]['days_absent_with_permission'].toString()} Days",
                                style: const TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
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
                              color: const Color(0xffe2f2f2),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: Text(
                                "${widget.data[i]['days_absent_without_permission'].toString()} Days",
                                style: const TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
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
                              color: const Color(0xffe2f2f2),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Container(
                              alignment: Alignment.topLeft,
                              child: Container(

                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child: Text(
                                    widget.data[i]['lesson_plan_ratings']
                                        .toString(),
                                    style: const TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                    ),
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
                              color: const Color(0xffe2f2f2),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Container(
                              alignment: Alignment.topLeft,
                              child: Container(

                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child: Text(
                                    "${widget.data[i]['excises_given'].toString()} Exercises",
                                    style: const TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                    ),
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
                              color: const Color(0xffe2f2f2),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(right: 10, left: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(0),
                              child: Text(
                                "${widget.data[i]['excises_marked'].toString()} Exercises",
                                style: const TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 10, left: 10),
                            child: Container(
                              alignment: Alignment.topLeft,
                              child: Container(
                                child: Padding(
                                  padding: EdgeInsets.only(left: 0),
                                  child: Text(
                                    widget.data[i]['cs_comments'] != null
                                        ? widget.data[i]['cs_comments']
                                            .toString()
                                        : "No Comments",
                                    style: const TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    ),


    ],
                ),
              ),
            ),

    );
  }
}
