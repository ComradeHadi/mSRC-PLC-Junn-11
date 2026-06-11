import 'package:flutter/material.dart';

import '../models/school_class.dart';
import '../store.dart';

class StudentAttendanceSummary extends StatefulWidget {
  final List<dynamic> data;

  // final String term;
  // final String semester;
  // final String year;

  StudentAttendanceSummary({
    Key? key,
    required this.data,
    // required this.term, required this.semester, required this.year
  }) : super(key: key);

  @override
  State<StudentAttendanceSummary> createState() =>
      _StudentAttendanceSummaryState();
}

class _StudentAttendanceSummaryState extends State<StudentAttendanceSummary> {
  // List<Map<String,dynamic>> _summaryData = data;
  List<SchoolClass> _classes = [];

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
          'Student Attendance Summary',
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
      body: Container(
        child: widget.data.isEmpty
            ? Container(
                width: double.infinity,
                alignment: Alignment.center,
                child: const Text(
                  "No Student Attendance Data Found.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,

                  ),
                ),
              )
            : ListView.builder(
                itemCount: widget.data.length,
                itemBuilder: (ctx, i) {
                  return Container(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: _getHeaderWidget(
                            widget.data[i]['week_number'].toString(),
                            widget.data[i]['semester_week_number'].toString(),
                            widget.data[i]['school_session_days'].toString(),
                            widget.data[i]['term'].toString(),
                            widget.data[i]['semester'].toString(),
                            widget.data[i]['year'].toString(),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  Container(
                                    color: Colors.blue,
                                    padding: const EdgeInsets.all(20),
                                    margin: const EdgeInsets.only(bottom: 15),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: <Widget>[
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text(
                                                "Grade",
                                                style: Theme.of(context)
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
                                                style: Theme.of(context)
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
                                                style: Theme.of(context)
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
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ...(widget.data[i]['attendance_data']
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
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        color:
                                                            Color(0xff0a5b9a),
                                                      ),
                                                      alignment:
                                                          Alignment.center,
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
                                                          e["class_id"] == 1
                                                              ? "KG1"
                                                              : e["class_id"] ==
                                                                      2
                                                                  ? "KG2"
                                                                  : e["class_id"] ==
                                                                          3
                                                                      ? "B1"
                                                                      : e["class_id"] ==
                                                                              4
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
                                                            fontStyle: FontStyle
                                                                .italic,
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.w900,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(children: [
                                                  Text(
                                                      e['normal']['stream'] !=
                                                              null
                                                          ? e['normal']
                                                                  ['stream']
                                                              .toString()
                                                          : 0.toString(),
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                      )),
                                                ]),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    Text(e['normal']['boys'] !=
                                                            null
                                                        ? e['normal']['boys']
                                                            .toString()
                                                        : 0.toString())
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    Text(e['normal']['girls'] !=
                                                            null
                                                        ? e['normal']['girls']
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
                                margin: const EdgeInsets.only(bottom: 10),
                                child: const Text(
                                  "Special Needs Attendance",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 25,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  Container(
                                    color: Colors.blue,
                                    padding: const EdgeInsets.all(20),
                                    margin: const EdgeInsets.only(bottom: 15),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: <Widget>[
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Text(
                                                "Grade",
                                                style: Theme.of(context)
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
                                                style: Theme.of(context)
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
                                                style: Theme.of(context)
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
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ...(widget.data[i]['attendance_data']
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
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        color:
                                                            Color(0xff0a5b9a),
                                                      ),
                                                      alignment:
                                                          Alignment.center,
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
                                                          e["class_id"] == 1
                                                              ? "KG1"
                                                              : e["class_id"] ==
                                                                      2
                                                                  ? "KG2"
                                                                  : e["class_id"] ==
                                                                          3
                                                                      ? "B1"
                                                                      : e["class_id"] ==
                                                                              4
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
                                                            fontStyle: FontStyle
                                                                .italic,
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.w900,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(children: [
                                                  Text(
                                                      e['special_needs']
                                                                  ['stream'] !=
                                                              null
                                                          ? e['special_needs']
                                                                  ['stream']
                                                              .toString()
                                                          : 0.toString(),
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                      )),
                                                ]),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    Text(e['special_needs']
                                                                ['boys'] !=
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
                                                                ['girls'] !=
                                                            null
                                                        ? e['special_needs']
                                                                ['girls']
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
    );
  }

  Widget _getHeaderWidget(String week_number, String semester_week_number,
      String school_session_days, String term, String semester, String year) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 20,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 30),
                      child: Text(
                        'Week Number $week_number',
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 30),
                      child: Text(
                        'Semester $semester',
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 30),
                      child: Text(
                        'Semester Week Number $semester_week_number',
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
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
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      child: Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: Text(
                      'School Session Days $school_session_days',
                      style: const TextStyle(
                        color: Color(0xff000000),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
                  Container(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 30),
                      child: Text(
                        'Term $term',
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 30),
                      child: Text(
                        'Year $year',
                        style: const TextStyle(
                          color: Color(0xff000000),
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
