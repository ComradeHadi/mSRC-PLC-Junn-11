import 'dart:convert';

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/user.dart';

import '../c.dart';
import '../store.dart';

class Meetings extends StatefulWidget {
  final List<dynamic> data;

  const Meetings({Key? key, required this.data}) : super(key: key);

  @override
  _MeetingsState createState() => _MeetingsState();
}

class _MeetingsState extends State<Meetings> {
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
    print("-------------------DATA -----------${widget.data}");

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
            'MEETINGS SUMMARY',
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
        body:  loading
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
            ]): Column(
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
                                'MEETINGS',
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
                            //       child: const Text(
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
                            //             color: const Color(0xff000000),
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
                      itemBuilder: (ctx, i) => Column(
                        children: [
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(vertical: 20),
                            color: const Color(0xff0a5b9a),
                            child: const Text(""),
                          ),
                          Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 20,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      child: Container(
                                          margin:
                                              const EdgeInsets.only(bottom: 10, top: 0),
                                          alignment: Alignment.topLeft,
                                          child: const Padding(
                                            padding: EdgeInsets.only(
                                              left: 0,
                                              right: 0,
                                            ),
                                            child: Text(
                                              "Number of SISO\'s visits during term/semester",
                                              style: TextStyle(
                                                color: Color(0xff0a5b9a),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w300,
                                              ),
                                            ),
                                          )),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      child: Container(
                                        alignment: Alignment.center,
                                        child: Container(
                                          height: 45,
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 0),
                                            child: Text(
                                                "${widget.data[i]["number_circuit_supervisor_visits"]}"),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      child: Container(
                                          margin:
                                              const EdgeInsets.only(bottom: 10, top: 20),
                                          alignment: Alignment.topLeft,
                                          child: const Padding(
                                            padding: EdgeInsets.only(
                                              left: 0,
                                              right: 0,
                                            ),
                                            child: Text(
                                              "Number of INSET for facilitators during semester",
                                              style: TextStyle(
                                                color: Color(0xff0a5b9a),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w300,
                                              ),
                                            ),
                                          )),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      child: Container(
                                        alignment: Alignment.center,
                                        child: Container(
                                          height: 45,
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 0),
                                            child: Text(
                                                "${widget.data[i]["number_inserts"]}"),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  right: 15,
                                  top: 10,
                                  bottom: 15,
                                ),
                                color: const Color(0xffe6e7e9),
                                child: Container(
                                    alignment: Alignment.center,
                                    child: const Padding(
                                      padding: EdgeInsets.only(
                                        left: 10,
                                        right: 20,
                                        top: 15,
                                        bottom: 15,
                                      ),
                                      child: Text(
                                        'Meetings',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    )),
                              ),
                              Container (
                                margin: const EdgeInsets.only(
                                    bottom: 2.5),
                                child: Row(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: 15),
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .center,
                                          children: [
                                            Container(
                                                child: const Padding(
                                                  padding:
                                                  EdgeInsets.only(
                                                      bottom: 10),
                                                  child: Text(
                                                    'Meeting',
                                                    style: TextStyle(
                                                      color: Color(
                                                          0xff000000),
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight.w300,
                                                    ),
                                                  ),
                                                )),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: 15),
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .center,
                                          children: [
                                            Container(
                                                child: const Padding(
                                                  padding:
                                                  EdgeInsets.only(
                                                      bottom: 10),
                                                  child: Text(
                                                    'Frequency',
                                                    style: TextStyle(
                                                      color: Color(
                                                          0xff000000),
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight.w300,
                                                    ),
                                                  ),
                                                )),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: 15),
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .center,
                                          children: [
                                            Container(
                                                child: const Padding(
                                                  padding:
                                                  EdgeInsets.only(
                                                      bottom: 10),
                                                  child: Text(
                                                    'Male',
                                                    style: TextStyle(
                                                      color: Color(
                                                          0xff000000),
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight.w300,
                                                    ),
                                                  ),
                                                )),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            right: 15),
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .center,
                                          children: [
                                            Container(
                                                child: const Padding(
                                                  padding:
                                                  EdgeInsets.only(
                                                      bottom: 10),
                                                  child: Text(
                                                    'Female',
                                                    style: TextStyle(
                                                      color: Color(
                                                          0xff000000),
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight.w300,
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
                              Column(
                                children: widget.data[i]
                                        ['school_meetings_data_object']
                                    .map<Widget>((item) => Column(
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 5,
                                              ),
                                              child:  item["measure_item"] == "Staff" ? Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(5),
                                                            color:
                                                                const Color(0xff0a5b9a),
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: const Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 10,
                                                              right: 10,
                                                              top: 15,
                                                              bottom: 15,
                                                            ),
                                                            child: Text(
                                                              'Staff',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xffffffff),
                                                                fontStyle: FontStyle
                                                                    .italic,
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight.w300,
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['times'] != null ? "${item['times']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['males_present'] != null ? "${item['males_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['females_present'] != null ? "${item['females_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ): null,
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 5,
                                              ),
                                              child:  item["measure_item"] == "SPAM" ? Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(5),
                                                            color: const Color(
                                                                0xff0a5b9a),
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: const Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 10,
                                                              right: 10,
                                                              top: 15,
                                                              bottom: 15,
                                                            ),
                                                            child: Text(
                                                              'SPAM',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xffffffff),
                                                                fontStyle: FontStyle
                                                                    .italic,
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight.w300,
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['times'] != null ? "${item['times']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['males_present'] != null ? "${item['males_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['females_present'] != null ? "${item['females_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ):null,
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 5,
                                              ),
                                              child:  item["measure_item"] == "PA" ? Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(5),
                                                            color:
                                                                const Color(0xff0a5b9a),
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: const Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 10,
                                                              right: 10,
                                                              top: 15,
                                                              bottom: 15,
                                                            ),
                                                            child: Text(
                                                              'PA Support',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xffffffff),
                                                                fontStyle: FontStyle
                                                                    .italic,
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight.w300,
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['times'] != null ? "${item['times']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['males_present'] != null ? "${item['males_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['females_present'] != null ? "${item['females_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ): null,
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 5,
                                              ),
                                              child:  item["measure_item"] == "SMC" ? Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(5),
                                                            color:
                                                                const Color(0xff0a5b9a),
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: const Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 10,
                                                              right: 10,
                                                              top: 15,
                                                              bottom: 15,
                                                            ),
                                                            child: Text(
                                                              'SMC',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xffffffff),
                                                                fontStyle: FontStyle
                                                                    .italic,
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight.w300,
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['times'] != null ? "${item['times']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['males_present'] != null ? "${item['males_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['females_present'] != null ? "${item['females_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ): null,
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 5,
                                              ),
                                              child:  item["measure_item"] == "PLC" ? Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(5),
                                                            color: const Color(
                                                                0xff0a5b9a),
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: const Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 10,
                                                              right: 10,
                                                              top: 15,
                                                              bottom: 15,
                                                            ),
                                                            child: Text(
                                                              'PLC',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xffffffff),
                                                                fontStyle: FontStyle
                                                                    .italic,
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight.w300,
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['times'] != null ? "${item['times']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['males_present'] != null ? "${item['males_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      margin: const EdgeInsets.only(
                                                          right: 15),
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        child: Container(
                                                          height: 45,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    left: 0),
                                                            child: Text(item['females_present'] != null ? "${item['females_present']}" : 0.toString()),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ) : null,
                                            ),
                                          ],
                                        )
                                ).toList(),
                              )

                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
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
      ),
    );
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
