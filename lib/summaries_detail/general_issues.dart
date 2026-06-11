import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/user.dart';

import '../c.dart';
import '../store.dart';

class GeneralIssues extends StatefulWidget {
  final List<dynamic> data;

  const GeneralIssues({Key? key, required this.data}) : super(key: key);

  @override
  _GeneralIssuesState createState() => _GeneralIssuesState();
}

class _GeneralIssuesState extends State<GeneralIssues> {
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
    print("------DATA ---------------${widget.data[0]['general_issues_data_object'][7]}-------------");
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
            'GENERAL ISSUES SUMMARY',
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
                            child: const Text(
                              'GENERAL ISSUES',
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
                                      color: const Color(0xff000000),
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
                      // Container(
                      //     child: Row(
                      //       children: [
                      //         const Padding(
                      //           padding: EdgeInsets.all(8.0),
                      //           child: const Text(
                      //             'Week:',
                      //             style: TextStyle(
                      //                 color: Color(0xff000000),
                      //                 fontSize: 17,
                      //                 fontWeight: FontWeight.normal),
                      //           ),
                      //         ),
                      //         Padding(
                      //           padding: const EdgeInsets.all(8.0),
                      //           child: Text(
                      //             "${widget.data[0]['week_number']}",
                      //             style: const TextStyle(
                      //                 color: const Color(0xff000000),
                      //                 fontSize: 17,
                      //                 fontWeight: FontWeight.normal),
                      //           ),
                      //         ),
                      //       ],
                      //     )),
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
                                  style: const TextStyle(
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
                                      color: const Color(0xff000000),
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
            Container(
              margin: const EdgeInsets.only(bottom: 10, top: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 15),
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
                                  'Issues',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 15,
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
                                  'Status',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 15,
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
                        children:
                        widget.data[i]['general_issues_data_object'].map<Widget>(
                              (item) => Column(
                            children: [

                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 5,
                                ),
                                child:   item["measure_item"] == "Do community members volunteer to be involved in teaching at school?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do community members volunteer to be involved in teaching at school?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Do SMCs and  PTA executives discuss and prepare the SPIP" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do SMCs and  PTA executives discuss and prepare the SPIP?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Do most parents attend PTA meetings?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do most parents attend PTA meetings?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 5
                                ),
                                child: item["measure_item"] == "Do parents or community members actively participate in school activities (e.g. drama, sports, music,open day speach day, and constitution work)" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do parents or community members actively participate in school activities (e.g. drama, sports, music,open day speach day, and constitution work)?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 5
                                ),
                                child: item["measure_item"] == "Do teachers use different teaching methods, for example plenary lessons and dividing the class into small groups to work?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do teachers use different teaching methods, for example plenary lessons and dividing the class into small groups to work?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 5
                                ),
                                child: item["measure_item"] == "Do children learn about HIV/AIDS in school" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do children learn about HIV/AIDS in school?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                ),
                                child: item["measure_item"] == "Are children who are pregnant allowed to attend school?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Are children who are pregnant allowed to attend school?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  bottom: 5
                                ),
                                child: item["measure_item"] == "Are girls who have had a baby allowed to come back to school after delivery" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Are girls who have had a baby allowed to come back to school after delivery?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Do girls and boys know who to report to in case of bullying or sexual harassment?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do girls and boys know who to report to in case of bullying or sexual harassment?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Do children and teachers wash their hands with soap" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Do children and teachers wash their hands with soap?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Is the school compound clean?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Is the school compound clean?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Does the school observe the COVID-19 protocols?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Does the school observe the COVID-19 protocols?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Does the school have and enforce policies prohibiting corporal punishment (for eg. caning)?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Does the school have and enforce policies prohibiting corporal punishment (for eg. caning)?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Does the school promote positive disciplinary procedures?" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Does the school promote positive disciplinary procedures?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    bottom: 5
                                ),
                                child: item["measure_item"] == "Is the school compound safe for children to play? (eg no busy roads,cattle grassing, river nearby etc)" ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 15),
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(5),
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
                                                'Is the school compound safe for children to play? (eg no busy roads,cattle grassing, river nearby etc)?',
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
                                        margin: const EdgeInsets.only(
                                            right: 15, left: 50),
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
                                                child: Text("${item["status"]}")),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ):null,
                              ),
                            ],
                          ),
                        ).toList()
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
            //         const EdgeInsets.only(right: 15, left: 5),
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
            // Container(
            //   margin: const EdgeInsets.symmetric(vertical: 15),
            //   width: double.infinity,
            //   color: const Color(0xff0a5b9a),
            //   child: const Text(""),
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