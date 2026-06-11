import 'dart:async';
import 'dart:convert';
import "dart:math" as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/teacher.dart';
import 'package:msrc/teacher_registration/teacher_edit.dart';

import '../c.dart';
import '../store.dart'; // import this

class TeacherDetails extends StatefulWidget {
  Teacher teacher;

  TeacherDetails(this.teacher, {Key? key}) : super(key: key);

  @override
  _TeacherDetailsState createState() => _TeacherDetailsState();
}

class _TeacherDetailsState extends State<TeacherDetails> {
  var loading = false;
  List<Teacher> _teachers = [];
  var formKey = GlobalKey<FormState>();

  List errorBag = [];


  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    fetchTeacher();
    setState(() {});
  }

  FutureOr _releaseTeacher() async {
    setState(() {
      loading = true;
    });

    var token = await Store.getToken();
    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var body = {
      "teacher_id": widget.teacher.id.toString(),
      "comment": "released"
    };
    var preview = [
      {
        "Name of Teacher ":
            widget.teacher.first_name ?? "" + " " + (widget.teacher.last_name ?? ""),
        "comment": "released"
      }
    ];

    var result = await confirmDialog(context, preview);

    //4
    if (!result) {
      return;
    }

    var dio = Store.dioRun();

    showLoaderDialog(context);

    try {
      var res = await dio.post("$BASE_URL/release-teacher",
          data: body, options: options);
      Navigator.pop(context);

      if (res.data['success']) {
        await alertDialog(context, 'Teacher Released Successfully');

        Navigator.pop(context);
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

        print(e.response);
        errorBag.add(e.response);
        alertDialog(context, errorBag.toString(), status: 'Error');
      }
    }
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
        print(res.data['data']);

        Store.setTeachers(res.data['data']);

        _teachers = Teacher.decode(jsonEncode(res.data['data']));

        var singleTeacher =
            _teachers.firstWhere((teacher) => teacher.id == widget.teacher.id);
        widget.teacher = singleTeacher;
        print("------------------------${singleTeacher}--------------------");

        if (_teachers.length == 0) {
          await alertDialog(context, 'No teacher found', status: 'Succeess');
          Navigator.pop(context);
        }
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

        print(e.response);
        errorBag.add(e.response);
        alertDialog(context, errorBag.toString(), status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

  // search/released-teachers/:staffId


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
          title: Text(
            'Teacher Details',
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
                } else if (result == 2) {
                  _releaseTeacher();
                } else if (result == 3) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => EditTeacher(widget.teacher)),
                  ).then((value) => {
                        fetchTeacher(),
                      });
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

                const PopupMenuDivider(),
                const PopupMenuItem(
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.0, right: 25),
                    child: Text(
                      'Release Teacher',
                      style: TextStyle(
                          color: Color(0xff3e3956),
                          fontSize: 20,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                  value: 2,
                ),
                const PopupMenuDivider(),
                const PopupMenuItem(
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.0, right: 25),
                    child: Text(
                      'Edit Teacher',
                      style: TextStyle(
                          color: Color(0xff3e3956),
                          fontSize: 20,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                  value: 3,
                ),
              ],
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Container(
                color: Color(0xff0a5b9a),
                child: Column(
                  children: [
                    Container(
                        alignment: Alignment.center,
                        child: Container(
                          height: 60,
                          width: 60,
                          margin: EdgeInsets.only(top: 20),
                          color: Color(0xffffffff),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Image.asset('assets/images/school43.png'),
                          ),
                        )),
                    Container(
                        alignment: Alignment.center,
                        child: const Padding(
                          padding: EdgeInsets.only(bottom: 30, top: 10),
                          child: Text(
                            'Teacher Details',
                            style: TextStyle(
                              color: Color(0xffffffff),
                              fontSize: 18,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        )),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: 30,
                  left: 15,
                  right: 5,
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
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      'Name of Teacher',
                                      style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  )),
                                  Container(
                                      child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 0,
                                    ),
                                    child: Text(
                                      '${widget.teacher.first_name} ${widget.teacher.last_name}',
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
                              margin: EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      'Gender',
                                      style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  )),
                                  Container(
                                      child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 0,
                                    ),
                                    child: Text(
                                      '${widget.teacher.gender}',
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
                    ),
                    Container(
                      margin: EdgeInsets.only(
                        bottom: 30,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      'Staff Number',
                                      style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  )),
                                  Container(
                                      child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 0,
                                    ),
                                    child: Text(
                                      '${widget.teacher.staff_number}',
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
                              margin: EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      'Rank',
                                      style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  )),
                                  Container(
                                      child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 0,
                                    ),
                                    child: Text(
                                      '${widget.teacher.rank}',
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
                    ),
                    Container(
                      margin: EdgeInsets.only(
                        bottom: 30,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      'Academic Qualification',
                                      style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  )),
                                  Container(
                                      child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 0,
                                    ),
                                    child: Text(
                                      '${widget.teacher.academic_qualification}',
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
                              margin: EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    child: const Padding(
                                      padding: EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Professional Qualification',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                      child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 0,
                                    ),
                                    child: Text(
                                      '${widget.teacher.professional_qualification}',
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
