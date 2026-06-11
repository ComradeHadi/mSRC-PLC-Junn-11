import "package:flutter/material.dart";
import 'package:msrc/set_week_details/set_week_details.dart';
import 'package:msrc/student_attendance/student_attendance.dart';
import 'package:msrc/student_enrollment/student_enrollment.dart';
import 'package:msrc/teacher_attendance/teacher_attendance.dart';

class WeeklyReport extends StatefulWidget {
  const WeeklyReport({Key? key}) : super(key: key);

  @override
  _WeeklyReportState createState() => _WeeklyReportState();
}

class _WeeklyReportState extends State<WeeklyReport> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
        ),
        home: Scaffold(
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
                'SRC Weekly',
                style: TextStyle(
                    color: Color(0xff000000),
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
            body: SingleChildScrollView(
                child: Column(
              children: <Widget>[
                Container(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SetWeekDetails()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 0, right: 4),
                                  child: Container(
                                    height: 50,
                                    width: 50,
                                    margin: EdgeInsets.only(
                                        bottom: 0, right: 10, left: 10),
                                    child: Image.asset(
                                        'assets/images/sch_review_menu_image.png'),
                                  ),
                                ),
                                const Padding(
                                  padding: const EdgeInsets.only(
                                    left: 0,
                                  ),
                                  child: Text(
                                    'Set Week Details',
                                    style: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 22,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Divider(
                        height: 2,
                        thickness: 4,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => StudentEnrollment()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 0, right: 4),
                                  child: Container(
                                    height: 50,
                                    width: 50,
                                    margin: EdgeInsets.only(
                                        bottom: 0, right: 10, left: 10),
                                    child:
                                        Image.asset('assets/images/weekly.png'),
                                  ),
                                ),
                                const Padding(
                                  padding: const EdgeInsets.only(
                                    left: 0,
                                  ),
                                  child: Text(
                                    'Student Enrollment',
                                    style: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Divider(
                        height: 2,
                        thickness: 4,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const StudentAttendance(
                                      enrollmentData: [],
                                      n_stream: [],
                                      s_stream: [],
                                    )),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 0, right: 4),
                                  child: Container(
                                    height: 50,
                                    width: 50,
                                    margin: EdgeInsets.only(
                                        bottom: 0, right: 10, left: 10),
                                    child:
                                        Image.asset('assets/images/weekly.png'),
                                  ),
                                ),
                                const Padding(
                                  padding: const EdgeInsets.only(
                                    left: 0,
                                  ),
                                  child: Text(
                                    'Student Attendance',
                                    style: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Divider(
                        height: 2,
                        thickness: 4,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => TeacherAttendance()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 0, right: 4),
                                  child: Container(
                                    height: 50,
                                    width: 50,
                                    margin: EdgeInsets.only(
                                        bottom: 0, right: 10, left: 10),
                                    child:
                                        Image.asset('assets/images/weekly.png'),
                                  ),
                                ),
                                const Padding(
                                  padding: const EdgeInsets.only(
                                    left: 0,
                                  ),
                                  child: Text(
                                    'Teacher Attendance',
                                    style: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Divider(
                        height: 2,
                        thickness: 4,
                      ),
                    ],
                  ),
                ),
              ],
            ))));
  }
}
