import 'dart:convert';

import 'package:flutter/cupertino.dart';
import "package:flutter/material.dart";
import 'package:msrc/teacher_list/teacher_list.dart';
import 'package:msrc/teacher_registration/teacher_registration.dart';
import 'package:msrc/termly_report/termly_report.dart';
import 'package:msrc/models/school.dart';
import 'package:msrc/models/user.dart';
import '../store.dart';
import '../c.dart';
import 'package:dio/dio.dart';

class Enrollment extends StatefulWidget {
  final List<dynamic> data;

  const Enrollment({Key? key, required this.data}) : super(key: key);

  @override
  _EnrollmentState createState() => _EnrollmentState();
}

class _EnrollmentState extends State<Enrollment> {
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
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
        ),
        home: Scaffold(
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
                'ENROLLMENT SUMMARY',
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
                        SizedBox(height: 30),
                        Center(
                          child: CircularProgressIndicator(),
                        )
                      ])
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                                    loading ? "..." : "${school_name.name}",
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
                                        'Week:',
                                        style: TextStyle(
                                            color: Color(0xff000000),
                                            fontSize: 17,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "${widget.data[0]['week_number']}",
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
                                          child: Text('Semester:',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text("${widget.data[0]['semester']}",style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                        ),
                                      ],
                                    )
                                ),
                                Container(
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text('Semester Week:',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text("${widget.data[0]['semester_week_number']}",style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                        ),
                                      ],
                                    )
                                ),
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
                          itemBuilder: (ctx, i) {
                            return Container(
                              child: Column(
                                children: [
                                  // Padding(
                                  //   padding: const EdgeInsets.all(8.0),
                                  //   child: _getHeaderWidget(
                                  //     widget.data[i]['week_number'].toString(),
                                  //     widget.data[i]['semester_week_number'].toString(),
                                  //     widget.data[i]['school_session_days'].toString(),
                                  //     widget.data[i]['term'].toString(),
                                  //     widget.data[i]['semester'].toString(),
                                  //     widget.data[i]['year'].toString(),
                                  //   ),
                                  // ),
                                  Container(
                                    color: Color(0xff0a5b9a),
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    width: double.infinity,
                                    height: 10,
                                    child: Text(""),
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    child: Column(
                                      children: [
                                        Column(
                                          children: [
                                            Container(
                                              color: Color(0xff0a5b9a),
                                              padding: const EdgeInsets.all(20),
                                              margin: const EdgeInsets.only(
                                                  bottom: 15),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: <Widget>[
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Grade",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Stream",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Boys",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Girls",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ...(widget.data[i]['enrolment_data']
                                                    as List<dynamic>)
                                                .map((e) {
                                              return Container(
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: <Widget>[
                                                        Expanded(
                                                          child: Column(
                                                            children: [
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5),
                                                                  color: Color(
                                                                      0xff0a5b9a),
                                                                ),
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    top: 15,
                                                                    bottom: 15,
                                                                  ),
                                                                  child: Text(
                                                                    e["class_id"] ==
                                                                            1
                                                                        ? "KG1"
                                                                        : e["class_id"] ==
                                                                                2
                                                                            ? "KG2"
                                                                            : e["class_id"] == 3
                                                                                ? "B1"
                                                                                : e["class_id"] == 4
                                                                                    ? "B2"
                                                                                    : e["class_id"] == 5
                                                                                        ? "B3"
                                                                                        : e["class_id"] == 6
                                                                                            ? "B4"
                                                                                            : e["class_id"] == 7
                                                                                                ? "B5"
                                                                                                : e["class_id"] == 8
                                                                                                    ? "B6"
                                                                                                    : e["class_id"] == 9
                                                                                                        ? "JHS1"
                                                                                                        : e["class_id"] == 10
                                                                                                            ? "JHS2"
                                                                                                            : e["class_id"] == 11
                                                                                                                ? "JHS3"
                                                                                                                : "",
                                                                    style:
                                                                        const TextStyle(
                                                                      color: Color(
                                                                          0xffffffff),
                                                                      fontStyle:
                                                                          FontStyle
                                                                              .italic,
                                                                      fontSize:
                                                                          14,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w900,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child:
                                                              Column(children: [
                                                            Text(
                                                              e['normal']['stream'] !=
                                                                      null
                                                                  ? e['normal'][
                                                                          'stream']
                                                                      .toString()
                                                                  : 0.toString(),
                                                            ),
                                                          ]),
                                                        ),
                                                        Expanded(
                                                          child: Column(
                                                            children: [
                                                              Text(e['normal'][
                                                                          'boys'] !=
                                                                      null
                                                                  ? "${e['normal']['boys'].toString()}"
                                                                  : 0.toString())
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Column(
                                                            children: [
                                                              Text(e['normal'][
                                                                          'girls'] !=
                                                                      null
                                                                  ? e['normal'][
                                                                          'girls']
                                                                      .toString()
                                                                  : 0.toString()),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const Divider(
                                                      height: 30,
                                                      indent: 40,
                                                      endIndent: 40,
                                                      thickness: 2,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    child: Column(
                                      children: [
                                        Container(
                                          margin:
                                              const EdgeInsets.only(bottom: 10),
                                          child: const Text(
                                            "SPECIAL NEEDS ENROLLMENT",
                                            style: TextStyle(
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            Container(
                                              color: Color(0xff0a5b9a),
                                              padding: const EdgeInsets.all(20),
                                              margin: const EdgeInsets.only(
                                                  bottom: 15),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: <Widget>[
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Grade",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Stream",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Boys",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "Girls",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ...(widget.data[i]['enrolment_data']
                                                    as List<dynamic>)
                                                .map((e) {
                                              return Container(
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: <Widget>[
                                                        Expanded(
                                                          child: Column(
                                                            children: [
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5),
                                                                  color: Color(
                                                                      0xff0a5b9a),
                                                                ),
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    top: 15,
                                                                    bottom: 15,
                                                                  ),
                                                                  child: Text(
                                                                    e["class_id"] ==
                                                                            1
                                                                        ? "KG1"
                                                                        : e["class_id"] ==
                                                                                2
                                                                            ? "KG2"
                                                                            : e["class_id"] == 3
                                                                                ? "B1"
                                                                                : e["class_id"] == 4
                                                                                    ? "B2"
                                                                                    : e["class_id"] == 5
                                                                                        ? "B3"
                                                                                        : e["class_id"] == 6
                                                                                            ? "B4"
                                                                                            : e["class_id"] == 7
                                                                                                ? "B5"
                                                                                                : e["class_id"] == 8
                                                                                                    ? "B6"
                                                                                                    : e["class_id"] == 9
                                                                                                        ? "JHS1"
                                                                                                        : e["class_id"] == 10
                                                                                                            ? "JHS2"
                                                                                                            : e["class_id"] == 11
                                                                                                                ? "JHS3"
                                                                                                                : "",
                                                                    style:
                                                                        const TextStyle(
                                                                      color: Color(
                                                                          0xffffffff),
                                                                      fontStyle:
                                                                          FontStyle
                                                                              .italic,
                                                                      fontSize:
                                                                          14,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w900,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child:
                                                              Column(children: [
                                                            Text(
                                                              e['special_needs']
                                                                          [
                                                                          'stream'] !=
                                                                      null
                                                                  ? e['special_needs']
                                                                          [
                                                                          'stream']
                                                                      .toString()
                                                                  : 0.toString(),
                                                            ),
                                                          ]),
                                                        ),
                                                        Expanded(
                                                          child: Column(
                                                            children: [
                                                              Text(e['special_needs']
                                                                          [
                                                                          'boys'] !=
                                                                      null
                                                                  ? " ${e['special_needs']['boys'].toString()}"
                                                                  : 0.toString())
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Column(
                                                            children: [
                                                              Text(e['special_needs']
                                                                          [
                                                                          'girls'] !=
                                                                      null
                                                                  ? e['special_needs']
                                                                          [
                                                                          'girls']
                                                                      .toString()
                                                                  : 0.toString()),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const Divider(
                                                      height: 30,
                                                      indent: 40,
                                                      endIndent: 40,
                                                      thickness: 2,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  )));
  }

  Widget _buildLoadingWidget(
      BuildContext context, double width, double height) {
    return Container(
      margin: EdgeInsets.only(left: 10, top: 20),
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.05)),
      child: Text(""),
    );
  }
}
