import 'dart:convert';

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/teacher.dart';
import 'package:msrc/models/user.dart';

import '../c.dart';
import '../store.dart';

class TeacherAttendance extends StatefulWidget {
  final List<dynamic> data;

  const TeacherAttendance({Key? key, required this.data}) : super(key: key);

  @override
  _TeacherAttendanceState createState() => _TeacherAttendanceState();
}

class _TeacherAttendanceState extends State<TeacherAttendance> {
  var loading = false;
  var errorBag = [];
  var toggle = false;

  List<School> schools = [];
  late School school_name;

  List<Teacher> teacher_names = [];
  List<Teacher> teachers_list =[];
  int? _currentTeacherNames = null;
  late Teacher teacher;

  List _teacher_data = [];

  @override
  void initState() {

    _teacher_data = widget.data;

    init();
    // setState(() {
    //   widget.data;
    // });
    print("------Inside Init state--------");
    super.initState();
  }

  late School _school;
  late User _headTeacher;
  var teachers = [];

  init() async {
    fetchTeacher();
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

      print("RESPONSE DATA ${res.data}");

      if (res.data['success']) {
        print("RESPONSE DATA ${res.data['data'].length}");

        Store.setTeachers(res.data['data']);

        teacher_names = Teacher.decode(jsonEncode(res.data['data']));
        // teacher_names = await Store.getTeachers();

        teachers = teacher_names;

        print(
            "----------------------- tetdkjadhadtw -------------------${teacher_names.where((tN) {
          return tN.id == widget.data[0]['teacher_id'];
        })}");

        var teacher;
        _teacher_data.forEach((teacher_item) {
          // var id = teacher_item['teacher_id'];
          teacher = teacher_names.firstWhere((tN) {
            return tN.id == teacher_item['teacher_id'];
          });

          setState(() {
            teachers_list.add(teacher!);
          });
          print("I AM THE TEACHERs LIST YOU ARE LOOKING FOR $teachers_list");
        });


        // for (int i = 0; i <= teacher_names.length; i++) {
        //   teacher = teacher_names
        //       .where((tN) => tN.id == widget.data[i]['teacher_id']).first;
        //
        //   if(teacher == null){
        //     print("ssssssssssssssssssssssssssssssssssssssssss");
        //   }
        //
        //
        //
        //   print("----------------------- dtatatatatata -------------------$teacher");
        //
        //   teachers.add(teacher);
        // }

        print(
            "-------hghj---${teacher_names.where((tN) => tN.id == _currentTeacherNames)}------------------");
        // _currentTeacherNames = teacher_names[0].id;

      }
    } catch (e) {
      print(e);
      teacher_names = await Store.getTeachers();
      // _currentTeacherNames = teacher_names[0].id;
      print(
          "----wwwsa------${teacher_names.map((t_n) => print(t_n))} ------------------");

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
  }

  _showDialog(BuildContext context,
      {required String gender,
      required String category,
      required String highestAcademicQualification,
      required String highestProfessionalQualification,
      required String classTaught,
      required String levelTaught,
      required String rank,
      required String classSubjectTaught,
      required String yearSpentInTheSchool,
      required String fullName,
      required int i}) {
    final AlertDialog dialog = AlertDialog(
      title: Text(
        'INFORMATION OF ${fullName.toUpperCase()}',
        style: const TextStyle(
          color: Color(0xff000000),
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
      ),
      content: Container(
        margin: const EdgeInsets.only(
          bottom: 20,
          left: 20,         right: 20,
        ),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: FittedBox(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: const Text(
                            'Gender:',
                            style: TextStyle(
                              color: Color(0xff000000),
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: Text(
                            gender,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff000000),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Category:',
                          style: TextStyle(
                            color: Color(0xff000000),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          category,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff000000),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Highest Academic Qualification:',
                          style: TextStyle(
                            color: Color(0xff000000),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          highestAcademicQualification,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff000000),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Highest Professional Qualification:',
                          style: TextStyle(
                            color: Color(0xff000000),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          highestProfessionalQualification,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff000000),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Rank:',
                          style: TextStyle(
                            color: Color(0xff000000),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          rank,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff000000),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('CLOSE',
          style: TextStyle(
              color: Color(0xff0a5b9a)
          ),),
        ),
      ],
    );

    showDialog(
        context: context,
        builder: (BuildContext context) {
          return dialog;
        });
  }

  @override
  Widget build(BuildContext context) {
    print(
        "--------------------DATA ATTENDANCE ----------${widget.data.length}");

    print("--------------------TEACHER ATTENDANCE ----------${widget.data}");
    print(
        "--------------------DATA TEACHER NAMES ----------${teacher_names.length}");
    print("--------------------DATA TEACHERS ----------${teacher_names}");

    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
        ),
        home: Scaffold(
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
                'TEACHER ATTENDANCE SUMMARY',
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
            body: teachers_list.isEmpty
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
                        const SizedBox(height: 30),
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
                                    'TEACHER ATTENDANCE',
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
                                        loading ? "..." : "${school_name.name}",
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
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(top: 35),
                          child: ListView.builder(
                            itemCount: teachers_list.length,
                            itemBuilder: (ctx, i) =>
                                showTeacherAttendanceWidget(
                              name: teachers_list[i].first_name ?? "" +
                                  " " +
                                ( teachers_list[i].last_name ?? ""),
                              staffId: teachers_list[i].staff_number ?? "",
                              daysPresent:
                              widget.data[i]['days_present'].toString(),
                              daysPunctual:
                              widget.data[i]['days_punctual'].toString(),
                              absentWithPermission: widget.data[i]
                                      ['days_absent_with_permission']
                                  .toString(),
                              absentWithoutPermission: widget.data[i]
                                      ['days_absent_without_permission']
                                  .toString(),
                              lessonPlans: widget.data[i]['lesson_plan_ratings']
                                  .toString(),
                              excercisesGiven:
                              widget.data[i]['excises_given'].toString(),
                              excercisesMarked:
                              widget.data[i]['excises_marked'].toString(),
                              showDialog: () => _showDialog(context,
                                  gender: teachers_list[i].gender ?? "",
                                  category: teachers_list[i].qualification ?? "",
                                  highestAcademicQualification:
                                      teachers_list[i].academic_qualification?? "",
                                  highestProfessionalQualification:
                                      teachers_list[i].professional_qualification ?? "",
                                  classSubjectTaught: "",
                                  classTaught: "",
                                  levelTaught: "",
                                  rank: teachers_list[i].rank ?? "",
                                  yearSpentInTheSchool: "",
                                  fullName: teachers_list[i].first_name ?? "" +
                                      " " +
                                      (teachers_list[i].last_name ?? ""),
                                  i: i),
                              i: i,
                            ),
                          ),
                        ),
                      ),

                      // Expanded(
                      //   child: ListView.builder(
                      //     itemCount: widget.data.length,
                      //     itemBuilder: (ctx, i) => Container(
                      //       child: Column(
                      //         children: <Widget>[
                      //           Container(
                      //             margin: const EdgeInsets.only(bottom: 20),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   decoration: const BoxDecoration(
                      //                     color: Color(0xff0a5b9a),
                      //                   ),
                      //                   alignment: Alignment.center,
                      //                   child: Padding(
                      //                     padding: const EdgeInsets.only(
                      //                       left: 10,
                      //                       right: 10,
                      //                       top: 15,
                      //                       bottom: 15,
                      //                     ),
                      //                     child: Text(
                      //                       "Teacher ${i + 1}",
                      //                       style: const TextStyle(
                      //                         fontSize: 20,
                      //                         color: Colors.white,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     color: const Color(0xffe2f2f2),
                      //                     alignment: Alignment.topLeft,
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Name of Teacher',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Container(
                      //                     alignment: Alignment.topLeft,
                      //                     child: Container(
                      //                       child:  Padding(
                      //                         padding: EdgeInsets.all(0),
                      //                         child: Text(
                      //                           teacher.first_name + " " + teacher.last_name,
                      //                           style:const TextStyle(
                      //                             fontSize: 16,
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(
                      //               bottom: 20,
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     alignment: Alignment.topLeft,
                      //                     color: const Color(0xffe2f2f2),
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Present',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Padding(
                      //                     padding: const EdgeInsets.all(0),
                      //                     child: Text(
                      //                       "${widget.data[i]['days_present'].toString()} Days",
                      //                       style: const TextStyle(
                      //                         fontSize: 16,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(
                      //               bottom: 20,
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     alignment: Alignment.topLeft,
                      //                     color: const Color(0xffe2f2f2),
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Punctual',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Padding(
                      //                     padding: const EdgeInsets.all(0),
                      //                     child: Text(
                      //                       "${widget.data[i]['days_punctual'].toString()} Days",
                      //                       style: const TextStyle(
                      //                         fontSize: 16,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(
                      //               bottom: 20,
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     color: const Color(0xffe2f2f2),
                      //                     alignment: Alignment.topLeft,
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Absent with permission',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Padding(
                      //                     padding: const EdgeInsets.all(0),
                      //                     child: Text(
                      //                       "${widget.data[i]['days_absent_with_permission'].toString()} Days",
                      //                       style: const TextStyle(
                      //                         fontSize: 16,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(
                      //               bottom: 20,
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     color: const Color(0xffe2f2f2),
                      //                     alignment: Alignment.topLeft,
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Absent (without permission)',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Padding(
                      //                     padding: const EdgeInsets.all(0),
                      //                     child: Text(
                      //                       "${widget.data[i]['days_absent_without_permission'].toString()} Days",
                      //                       style: const TextStyle(
                      //                         fontSize: 16,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(
                      //               bottom: 20,
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     color: const Color(0xffe2f2f2),
                      //                     alignment: Alignment.topLeft,
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Lesson Plan',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Container(
                      //                     alignment: Alignment.topLeft,
                      //                     child: Container(
                      //
                      //                       child: Padding(
                      //                         padding: const EdgeInsets.all(0),
                      //                         child: Text(
                      //                           widget.data[i]['lesson_plan_ratings']
                      //                               .toString(),
                      //                           style: const TextStyle(
                      //                             fontSize: 16,
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(
                      //               bottom: 20,
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     color: const Color(0xffe2f2f2),
                      //                     alignment: Alignment.topLeft,
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Exercises Given',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Container(
                      //                     alignment: Alignment.topLeft,
                      //                     child: Container(
                      //
                      //                       child: Padding(
                      //                         padding: const EdgeInsets.all(0),
                      //                         child: Text(
                      //                           "${widget.data[i]['excises_given'].toString()} Exercises",
                      //                           style: const TextStyle(
                      //                             fontSize: 16,
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(
                      //               bottom: 20,
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     color: const Color(0xffe2f2f2),
                      //                     alignment: Alignment.topLeft,
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Exercises Marked',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: const EdgeInsets.only(right: 10, left: 10),
                      //                   child: Padding(
                      //                     padding: const EdgeInsets.all(0),
                      //                     child: Text(
                      //                       "${widget.data[i]['excises_marked'].toString()} Exercises",
                      //                       style: const TextStyle(
                      //                         fontSize: 16,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           Container(
                      //             margin: EdgeInsets.only(bottom: 5),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 15),
                      //                   child: Container(
                      //                     alignment: Alignment.topLeft,
                      //                     color: const Color(0xffe2f2f2),
                      //                     child: const Padding(
                      //                       padding: EdgeInsets.only(
                      //                         left: 10,
                      //                         right: 10,
                      //                         top: 15,
                      //                         bottom: 10,
                      //                       ),
                      //                       child: Text(
                      //                         'Comment',
                      //                         style: TextStyle(
                      //                           color: Color(0xff0a5b9a),
                      //                           fontSize: 18,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 Container(
                      //                   margin: EdgeInsets.only(right: 10, left: 10),
                      //                   child: Container(
                      //                     alignment: Alignment.topLeft,
                      //                     child: Container(
                      //                       child: Padding(
                      //                         padding: EdgeInsets.only(left: 0),
                      //                         child: Text(
                      //                           widget.data[i]['cs_comments'] != null
                      //                               ? widget.data[i]['cs_comments']
                      //                               .toString()
                      //                               : "No Comments",
                      //                           style: const TextStyle(
                      //                             fontSize: 16,
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ),
                      //                 const SizedBox(
                      //                   height: 10,
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  )));
  }

  Widget showTeacherClassManagementWidget({
    required String name,
    required String stuffId,
    required int i,
  }) {
    // teacher = teacher_names
    //     .where((tN) => tN.id == widget.data[i]['teacher_id'])
    //     .first;

    return Container(
      decoration: new BoxDecoration(
        borderRadius: BorderRadius.circular(5.0),
        color: const Color(0xff0a5b9a),
      ),
      margin: const EdgeInsets.only(
        bottom: 20,
        left: 20,
        right: 20,
      ),
      child: Container(
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(
                bottom: 5,
                top: 5,
                left: 10,
                right: 10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 15),
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: const Text(
                        'Full Name:',
                        style: TextStyle(
                          color: Color(0xffe5c00b),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 10, left: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(0),
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                bottom: 5,
                top: 5,
                left: 10,
                right: 10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 15),
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: const Text(
                        'Staff No:',
                        style: TextStyle(
                          color: Color(0xffe5c00b),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 10, left: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(0),
                      child: Text(
                        stuffId,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                bottom: 5,
                top: 5,
                left: 10,
                right: 10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 15),
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: const Text(
                        'Class Control:',
                        style: TextStyle(
                          color: Color(0xffe5c00b),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 10, left: 10),
                    child: const Padding(
                      padding: EdgeInsets.all(0),
                      child: Text(
                        "",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                bottom: 5,
                top: 5,
                left: 10,
                right: 10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 15),
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: const Text(
                        'Children Behaviour:',
                        style: TextStyle(
                          color: Color(0xffe5c00b),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 10, left: 10),
                    child: const Padding(
                      padding: EdgeInsets.all(0),
                      child: Text(
                        "",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                bottom: 5,
                top: 5,
                left: 10,
                right: 10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 15),
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: const Text(
                        'Children Participation:',
                        style: TextStyle(
                          color: Color(0xffe5c00b),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 10, left: 10),
                    child: const Padding(
                      padding: EdgeInsets.all(0),
                      child: Text(
                        "",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget showTeacherAttendanceWidget(
      {required String name,
      required String staffId,
      required String daysPresent,
      required String daysPunctual,
      required String absentWithPermission,
      required String absentWithoutPermission,
      required String lessonPlans,
      required String excercisesGiven,
      required String excercisesMarked,
      required VoidCallback showDialog,
      required int i}) {
    // teacher = teacher_names
    //     .where((tN) => tN.id == widget.data[i]['teacher_id'])
    //     .first;

    return InkWell(
      onTap: showDialog,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: const Color(0xff0a5b9a),
        ),
        margin: const EdgeInsets.only(
          bottom: 20,
          left: 20,
          right: 20,
        ),
        child: Container(
          margin: const EdgeInsets.all(10),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Full Name:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Staff No:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          staffId,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Days Present:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          daysPresent,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Days Punctual:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          daysPunctual,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Absent With Permission:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          absentWithPermission,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Absent Without Permission:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          absentWithoutPermission,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Lesson Plans:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          lessonPlans,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Exercises Given:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          excercisesGiven,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 5,
                  top: 5,
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Text(
                          'Exercises Marked:',
                          style: TextStyle(
                            color: Color(0xffe5c00b),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 10, left: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Text(
                          excercisesMarked,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffffffff),
                          ),
                        ),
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

  Widget _buildLoadingWidget(
      BuildContext context, double width, double height) {
    return Container(
      margin: const EdgeInsets.only(left: 10, top: 20),
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.05)),
      child: const Text(""),
    );
  }
}
