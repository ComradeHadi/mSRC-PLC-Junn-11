import 'dart:convert';

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/user.dart';

import '../c.dart';
import '../store.dart';

class StrandsCovered extends StatefulWidget {
  final List<dynamic> data;

  const StrandsCovered({Key? key, required this.data}) : super(key: key);

  @override
  _StrandsCoveredState createState() => _StrandsCoveredState();
}

class _StrandsCoveredState extends State<StrandsCovered> {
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
    print("DATA -- ${widget.data}");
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
            'STRANDS COVERED SUMMARY',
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
            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
                  child: const CircularProgressIndicator(),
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
                                'STRANDS COVERED',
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
                                  child: const Text(
                                    'School:',
                                    style: const TextStyle(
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
                                        color: const Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            // Container(
                            //     child: Row(
                            //   children: [
                            //     const Padding(
                            //       padding: EdgeInsets.all(8.0),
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
                            //         style: const TextStyle(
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
                                const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: const Text(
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
                                        color: const Color(0xff000000),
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
                                  child: const Text(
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
                                  child: const Text(
                                    'Submitted By:',
                                    style: const TextStyle(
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
                                        color: const Color(0xff000000),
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
                      itemBuilder: (ctx, i) => Container(
                        child: Column(
                          children: <Widget>[
                            Container(
                              margin: const EdgeInsets.only(
                                bottom: 20,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: (widget.data[i]
                                        ["units_covered_object"])
                                    .map<Widget>(
                                      (e) => Container(
                                        child: Column(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 15,
                                                      horizontal: 10),
                                              decoration: const BoxDecoration(
                                                color: const Color(0xff0a5b9a),
                                              ),
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 20,
                                                vertical: 20,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: <Widget>[
                                                  Container(
                                                    child: Container(
                                                        alignment:
                                                            Alignment.topLeft,
                                                        child: const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                            left: 0,
                                                            right: 0,
                                                          ),
                                                          child: Text(
                                                            'Subject',
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w300,
                                                            ),
                                                          ),
                                                        )),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                            right: 10, left: 0),
                                                    child: Container(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(0),
                                                        child: Text(
                                                          e["subject_id"] == 1
                                                              ? "Mathematics"
                                                              : e["subject_id"] ==
                                                                      2
                                                                  ? "Ghanaian Language"
                                                                  : e["subject_id"] ==
                                                                          3
                                                                      ? "English"
                                                                      : e["subject_id"] ==
                                                                              4
                                                                          ? "Numeracy"
                                                                          : e["subject_id"] == 5
                                                                              ? "Literacy"
                                                                              : e["subject_id"] == 6
                                                                                  ? "OWOP"
                                                                                  : e["subject_id"] == 7
                                                                                      ? "History"
                                                                                      : e["subject_id"] == 8
                                                                                          ? "Computing"
                                                                                          : e["subject_id"] == 9
                                                                                              ? "Science"
                                                                                              : e["subject_id"] == 10
                                                                                                  ? "French"
                                                                                                  : e["subject_id"] == 11
                                                                                                      ? "P.E"
                                                                                                      : e["subject_id"] == 12
                                                                                                          ? "Arabic"
                                                                                                          : e["subject_id"] == 13
                                                                                                              ? "Social Studies"
                                                                                                              : e["subject_id"] == 14
                                                                                                                  ? "RME"
                                                                                                                  : e["subject_id"] == 15
                                                                                                                      ? "BDT"
                                                                                                                      : "",
                                                          style:
                                                              const TextStyle(
                                                                  color: Colors
                                                                      .white),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 20,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: <Widget>[
                                                  Container(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      child: const Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                          left: 0,
                                                          right: 0,
                                                          top: 20,
                                                          bottom: 10,
                                                        ),
                                                        child: Text(
                                                          'Strands Covered',
                                                          style: TextStyle(
                                                            color: Color(
                                                                0xff0a5b9a),
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                            right: 10, left: 0),
                                                    child: Container(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(0),
                                                        child: Text(
                                                          e["units_covered"] !=
                                                                  null
                                                              ? "${e["units_covered"].toString()}"
                                                              : "0",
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
                                    )
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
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
