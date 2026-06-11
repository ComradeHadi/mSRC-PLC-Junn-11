import 'dart:convert';

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/school_class.dart';
import 'package:msrc/models/subject.dart';
import 'package:msrc/models/user.dart';

import '../c.dart';
import '../store.dart';

class PupilPerformance extends StatefulWidget {
  final List<dynamic> data;

  const PupilPerformance({Key? key, required this.data}) : super(key: key);

  @override
  _PupilPerformanceState createState() => _PupilPerformanceState();
}

class _PupilPerformanceState extends State<PupilPerformance> {
  var _kg_subject = [
    {"name": " Numeracy"},
    {"name": "Literacy"},
    {"name": "OWOP"}
  ];
  var _primary_subjects = [
    {"name": "English"},
    {"name": "Mathematics"},
    {"name": "OWOP"},
    {"name": "Science"},
    {"name": "French"},
    {"name": "P.E"},
    {"name": "RME"},
    {"name": "Computing"},
    {"name": "Ghanaian Language"}
  ];
  var _jhs_subjects = [
    {"name": "English"},
    {"name": "Mathematics"},
    {"name": "OWOP"},
    {"name": "Science"},
    {"name": "French"},
    {"name": "P.E"},
    {"name": "RME"},
    {"name": "Computing"},
    {"name": "Ghanaian Language"},
    {"name": "Social Studies"},
    {"name": "BDT"},
    {"name": "Arabic"}
  ];

  var loading = false;
  var errorBag = [];

  List<School> schools = [];
  late School school_name;

  List<SchoolClass> _classes = [];

  int? _currentClasses = -1;

  List<Subject> _subjects = [];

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

    var classes = await Store.getSchoolClasses();

    classes.sort((a, b) => a.id.compareTo(b.id));

    var subjects = await Store.getSubjects();

    setState(() {
      _school = school;
      _headTeacher = user;
      _classes = classes;
      _currentClasses = _classes[0].id;
      _subjects = subjects;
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
    print("DATA --------------------------${widget.data}");
    print(
        "DATA  SPECIFIC PERFORMANCE DATA --------------------------${widget.data[0]['exams_performance_data_object']}");

    print(
        "DATA  SPECIFIC PERFORMANCE DATA --------------------------${widget.data.length}");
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
            'PUPIL PERFORMANCE SUMMARY',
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
              const SizedBox(height:30),
              const Center(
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
                                child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'PUPIL PERFORMANCE',
                                style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                              ),
                            )),
                            Container(
                                child: Row(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.all(8.0),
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
                                    loading? "..." : "${school_name.name}",
                                    style: const TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            // Container(
                            //     child: Row(
                            //       children: [
                            //         const Padding(
                            //           padding: EdgeInsets.all(8.0),
                            //           child: Text('Week:',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                            //         ),
                            //         Padding(
                            //           padding: const EdgeInsets.all(8.0),
                            //           child: Text("${widget.data[0]['week_number']}",style: const TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                            //         ),
                            //       ],
                            //     )
                            // ),
                            Container(
                                child: Row(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.all(8.0),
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
                                    style: const TextStyle(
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
                                const Padding(
                                  padding: EdgeInsets.all(8.0),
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
                                    style: const TextStyle(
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
                                const Padding(
                                  padding: EdgeInsets.all(8.0),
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
                                    style: const TextStyle(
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

                  // widget.data[0]['exams_performance_data_object']

                  Container(
                    margin: const EdgeInsets.only(
                      bottom: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          child: Container(
                              alignment: Alignment.topLeft,
                              child: const Padding(
                                padding: EdgeInsets.only(
                                  left: 0,
                                  right: 0,
                                ),
                                child: Text(
                                  'Grade',
                                  style: TextStyle(
                                    color: Color(0xff0a5b9a),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              )),
                        ),
                        Container(
                          margin: const EdgeInsets.only(right: 10, left: 0),
                          child: Container(
                            alignment: Alignment.topLeft,
                            child: Container(
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                      width: 1.0, color: Color(0xff0a5b9a)),
                                ),
                              ),
                              child: const Padding(
                                  padding: EdgeInsets.all(0),
                                  child: Text("")),
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(right: 10, left: 0),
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
                                  value: _currentClasses,
                                  items: _classes.map((classes) {
                                    return DropdownMenuItem(
                                      value: classes.id,
                                      child: Text(
                                        '${classes.name}',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentClasses = val),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                      child: ListView.builder(
                    itemCount: widget.data.length,
                    itemBuilder: (ctx, i) => Column(
                      children: [
                        ...getSubjects(_currentClasses,
                            widget.data[i]['exams_performance_data_object']),
                        // Container(
                        //   margin: const EdgeInsets.only(bottom: 5),
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Container(
                        //         margin: const EdgeInsets.only(right: 15),
                        //         child: Container(
                        //             alignment: Alignment.topLeft,
                        //             child: const Padding(
                        //               padding: EdgeInsets.only(
                        //                 left: 10,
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
                        //         const EdgeInsets.only(right: 15, left: 5, top: 10, bottom : 10),
                        //         child: Container(
                        //           alignment: Alignment.topLeft,
                        //           child: Container(
                        //             child: Padding(
                        //               padding: const EdgeInsets.only(left: 0),
                        //               child: Text(widget.data[0]
                        //               ["cs_comments"] !=
                        //                   null
                        //                   ? "${widget.data[0]["cs_comments"]}"
                        //                   : "No Comment"),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  )),
                ],
              ),
      ),
    );
  }

  List<Widget> getSubjects(int? value, data) {
    var _data_source;
    var _currentData;

    for (int i =0; i<data.length; i++) {
      print("data from loop------------ ${data[i]}");
      if(data[i]['class_id'] == value){
        _currentData = data;
      }else{
        data =[];
      }
    };

    switch (value) {
      case 1:
        _data_source = _kg_subject;
        break;
      case 2:
        _data_source = _kg_subject;
        break;
      case 3:
        _data_source = _primary_subjects;
        break;
      case 4:
        _data_source = _primary_subjects;
        break;
      case 5:
        _data_source = _primary_subjects;
        break;
      case 6:
        _data_source = _primary_subjects;
        break;
      case 7:
        _data_source = _primary_subjects;
        break;
      case 8:
        _data_source = _primary_subjects;
        break;
      case 9:
        _data_source = _jhs_subjects;
        break;
      case 10:
        _data_source = _jhs_subjects;
        break;
      case 11:
        _data_source = _jhs_subjects;
        break;
    }

    print("CURRENT DATA --------------- $data");
    print("CURRENT CLASSES --------------- $_currentClasses");

    return data.map<Widget>((subject) {
      var index = _data_source.indexOf(subject);
      return Column(
        children: [
          Container(
            margin: const EdgeInsets.only(
              right: 15,
              top: 10,
              bottom: 15,
            ),
            color: const Color(0xffe6e7e9),
            child: Container(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 10,
                    right: 20,
                    top: 15,
                    bottom: 15,
                  ),
                  child: Text(
                    subject['subject_name'],
                    style: const TextStyle(
                      color: Color(0xff000000),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )),
          ),
          Container(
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
                      children: [
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xff0a5b9a),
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
                                'Average Score.',
                                style: TextStyle(
                                  color: Color(0xffffffff),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: Text(subject['average_score'] != null
                                    ? subject['average_score']
                                    : 0.toString()),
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
                      children: [
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xff0a5b9a),
                            ),
                            alignment: Alignment.center,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 5,
                                right: 5,
                                top: 15,
                                bottom: 15,
                              ),
                              child: Text(
                                'Student Above Average',
                                style: TextStyle(
                                  color: Color(0xffffffff),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: Text(subject[
                                            'number_of_people_above_average'] !=
                                        null
                                    ? subject['number_of_people_above_average']
                                    : 0.toString()),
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
                      children: [
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xff0a5b9a),
                            ),
                            alignment: Alignment.center,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 5,
                                right: 5,
                                top: 15,
                                bottom: 15,
                              ),
                              child: Text(
                                'Student Below Average',
                                style: TextStyle(
                                  color: Color(0xffffffff),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                  padding: const EdgeInsets.only(left: 0),
                                  child: Text(subject[
                                  'number_of_people_below_average'] !=
                                      null
                                      ? subject['number_of_people_below_average']
                                      : 0.toString())),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }).toList();
  }

  Widget _buildLoadingWidget(BuildContext context, double width, double height ) {
    return Container(
      margin: const EdgeInsets.only(left:10, top:20),
      width:width,
      height: height,
      decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.05)
      ),
      child: const Text(""),
    );
  }

}
