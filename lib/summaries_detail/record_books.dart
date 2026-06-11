import 'dart:convert';

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/user.dart';

import '../c.dart';
import '../store.dart';

class RecordBooks extends StatefulWidget {
  final List<dynamic> data;

  const RecordBooks({Key? key, required this.data}) : super(key: key);

  @override
  _RecordBooksState createState() => _RecordBooksState();
}

class _RecordBooksState extends State<RecordBooks> {
  var loading = false;
  var errorBag = [];

  List<School> schools = [];
  late School school_name;

  @override
  void initState() {
    init();
    print("------Inside Init state--------");
    super.initState();
  }

  late School _school;
  late User _headTeacher;

  init() async {
    fetchSchools();
    var school = await Store.getSchool();
    var user = await Store.getUser();

    setState(() {
      _school = school;
      _headTeacher = user;
    });
  }

  fetchSchools() async {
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
      var res = await dio.get("$BASE_URL/schools", options: options);

      print(
          "---eeeeeeeeeeeeeeeeeeeee----------------------${res.data['data']}--------------- DATATATATATATA");

      if (res.data['success']) {
        // Store.setTeachers(res.data['data']);

        schools = School.decode(jsonEncode(res.data['data']));

        print("SCHOOL -----------${schools}");
        //

        print(
            "----------${schools.firstWhere((tN) => tN.id == widget.data[0]['school_id'])}------------------");
        // _currentTeacherNames = teacher_names[0].id;
        school_name =
            schools.where((tN) => tN.id == widget.data[0]['school_id']).first;
      }
    } catch (e) {
      print(e);
      // teacher_names = await Store.getTeachers();
      // // _currentTeacherNames = teacher_names[0].id;
      // print(
      //     "----------${teacher_names.map((t_n) => print(t_n))} ------------------");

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
    print("------DATA ---------------${widget.data}-------------");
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
            'RECORD BOOKS SUMMARY',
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
        body: loading
            ? Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLoadingWidget(context, 200, 20),
                  _buildLoadingWidget(context, 100, 20),
                  _buildLoadingWidget(context, 140, 20),
                  _buildLoadingWidget(context, 150, 20),
                  _buildLoadingWidget(context, 170, 20),
                  _buildLoadingWidget(context, 190, 20),
                ],
              ),
              SizedBox(height:30),
              Center(
                child: CircularProgressIndicator(),
              )
            ])
            : Column(
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 20, bottom: 10, left: 5, right: 15),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'RECORD BOOKS',
                                style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                              ),
                            )),
                            Container(
                                child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'School:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    loading ? "..." : "${school_name.name}",
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            // Container(
                            //     child: Row(
                            //   children: [
                            //     Padding(
                            //       padding: const EdgeInsets.all(8.0),
                            //       child: Text(
                            //         'Week:',
                            //         style: TextStyle(
                            //             color: Color(0xff000000),
                            //             fontSize: 17,
                            //             fontWeight: FontWeight.normal),
                            //       ),
                            //     ),
                            //     Padding(
                            //       padding: const EdgeInsets.all(8.0),
                            //       child: Text(
                            //         "${widget.data[0]['week_number']}",
                            //         style: TextStyle(
                            //             color: Color(0xff000000),
                            //             fontSize: 17,
                            //             fontWeight: FontWeight.normal),
                            //       ),
                            //     ),
                            //   ],
                            // )),
                            Container(
                                child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Term:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "${widget.data[0]['term']} Term",
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            Container(
                                child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Year:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "${widget.data[0]['year']}",
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            Container(
                                child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Submitted By:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    '${_headTeacher.fullName}',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                          ]),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                        itemCount: widget.data.length,
                        itemBuilder: (ctx, i) => Column(
                          children: [
                            Container(
                              width: double.infinity,
                              margin: EdgeInsets.symmetric(vertical: 20),
                              color: Color(0xff0a5b9a),
                              child: Text(""),
                            ),
                            Column(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10, top: 10),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                      child: const Padding(
                                                    padding:
                                                        EdgeInsets.only(bottom: 10),
                                                    child: Text(
                                                      'Records/Performance',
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
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                      child: const Padding(
                                                    padding:
                                                        EdgeInsets.only(bottom: 10),
                                                    child: Text(
                                                      'Availability',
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
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(
                                        bottom: 20,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'SBA',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["sba"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'Log Book ',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["log_book"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'Visitors Log Book',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["visitors_log"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'Class Register',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["class_register"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'Inventory Books',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["inventory_books"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'Movement Book',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["movement_register"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'Admission Register',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["admission_register"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'Teacher Attendance Register',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["teacher_attendance_register"]}")),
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
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15),
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: Color(0xff0a5b9a),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 10,
                                                      right: 10,
                                                      top: 15,
                                                      bottom: 15,
                                                    ),
                                                    child: Text(
                                                      'SPIP',
                                                      style: TextStyle(
                                                        color: Color(0xffffffff),
                                                        fontStyle: FontStyle.italic,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.only(right: 15,left:50),
                                              child: Container(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  height: 45,
                                                  decoration: const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          width: 1.0,
                                                          color: Color(0xff0a5b9a)),
                                                    ),
                                                  ),
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(0),
                                                      child: Text("${widget.data[i]['record_books_data_object']["school_performance_improvement_plan"]}")),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Container(
                                    //   margin: EdgeInsets.only(bottom: 5),
                                    //   child: Column(
                                    //     crossAxisAlignment:
                                    //         CrossAxisAlignment.start,
                                    //     children: [
                                    //       Container(
                                    //         margin: EdgeInsets.only(right: 15),
                                    //         child: Container(
                                    //             alignment: Alignment.topLeft,
                                    //             child: const Padding(
                                    //               padding: EdgeInsets.only(
                                    //                 left: 5,
                                    //                 right: 10,
                                    //                 top: 15,
                                    //                 bottom: 10,
                                    //               ),
                                    //               child: Text(
                                    //                 'Comment',
                                    //                 style: TextStyle(
                                    //                   color: Color(0xff0a5b9a),
                                    //                   fontSize: 16,
                                    //                   fontWeight: FontWeight.w300,
                                    //                 ),
                                    //               ),
                                    //             )),
                                    //       ),
                                    //       Container(
                                    //         margin:
                                    //             EdgeInsets.only(right: 15, left: 5),
                                    //         child: Container(
                                    //           alignment: Alignment.topLeft,
                                    //           child: Container(
                                    //             child: Padding(
                                    //               padding: EdgeInsets.only(left: 0),
                                    //               child: Text(widget.data[i]["cs_comments"] !=null?"${widget.data[i]["cs_comments"]}" : "No Comment"),
                                    //             ),
                                    //           ),
                                    //         ),
                                    //       ),
                                    //     ],
                                    //   ),
                                    // ),
                                  ],
                                ),
                          ],
                        )),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildLoadingWidget(BuildContext context, double width, double height ) {
    return Container(
      margin: EdgeInsets.only(left:10, top:20),
      width:width,
      height: height,
      decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.05)
      ),
      child: Text(""),
    );
  }

}
