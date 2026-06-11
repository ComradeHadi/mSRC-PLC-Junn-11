import "package:flutter/material.dart";
import 'package:msrc/menu/menu.dart';
import 'package:msrc/teacher_list/teacher_list.dart';
import 'package:msrc/teacher_registration/teacher_registration.dart';
import 'package:msrc/termly_report/termly_report.dart';
import 'package:msrc/weekly_report/weekly_report.dart';

class Report extends StatefulWidget {
  const Report({Key? key}) : super(key: key);

  @override
  _ReportState createState() => _ReportState();
}

class _ReportState extends State<Report> {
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
                'SCHOOL REPORT CARD MENU',
                style: TextStyle(
                    color: Color(0xff3e3956),
                    fontSize: 20,
                    fontWeight: FontWeight.w400),
              ),
              actions: <Widget>[
                PopupMenuButton(
                  onSelected: (result) async {
                    if (result == 0) {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (ctx) => const Menu()),
                      );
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
            body: Center(
                child: Container(
                    constraints: const BoxConstraints.expand(),
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            image:
                                AssetImage('assets/images/bg_with_image.jpg'),
                            fit: BoxFit.cover)),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 100, bottom: 10, left: 15, right: 15),
                              child: Column(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                WeeklyReport()),
                                      );
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(bottom: 10),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                        color: Color(0xffffffff),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              height: 50,
                                              width: 50,
                                              margin: EdgeInsets.only(
                                                  bottom: 0,
                                                  right: 10,
                                                  left: 10),
                                              child: Image.asset(
                                                  'assets/images/weekly.png'),
                                            ),
                                          ),
                                          Container(
                                              child: const Padding(
                                            padding: EdgeInsets.all(1),
                                            child: Text(
                                              'Weekly Reports',
                                              style: TextStyle(
                                                color: Color(0xff000000),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          )),
                                        ],
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                TermlyReport()),
                                      );
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(bottom: 10),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                        color: Color(0xffffffff),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              height: 50,
                                              width: 50,
                                              margin: EdgeInsets.only(
                                                  bottom: 0,
                                                  right: 10,
                                                  left: 10),
                                              child: Image.asset(
                                                  'assets/images/termly.png'),
                                            ),
                                          ),
                                          Container(
                                              child: const Padding(
                                            padding: EdgeInsets.all(1),
                                            child: Text(
                                              'Termly Report',
                                              style: TextStyle(
                                                color: Color(0xff000000),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          )),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Container(
                                  //   margin: EdgeInsets.only(bottom:10),
                                  //   decoration: BoxDecoration(
                                  //     borderRadius: BorderRadius.circular(5.0),
                                  //     color: Color(0xffffffff),
                                  //   ),
                                  //   child: Row(
                                  //     children: [
                                  //       Padding(
                                  //         padding: const EdgeInsets.all(8.0),
                                  //         child: Container(
                                  //           height: 50,
                                  //           width: 50,
                                  //           margin: EdgeInsets.only(bottom: 0,right: 10,left: 10),
                                  //           child: Image.asset('assets/images/sch_src_menu_image.png'),
                                  //
                                  //         ),
                                  //       ),
                                  //       Container(
                                  //           child: const Padding(
                                  //             padding: EdgeInsets.all(1),
                                  //             child: Text('Resend Data',style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.w400,),),
                                  //
                                  //           )
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                TeacherList()),
                                      );
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(bottom: 10),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                        color: Color(0xffffffff),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              height: 50,
                                              width: 50,
                                              margin: EdgeInsets.only(
                                                  bottom: 0,
                                                  right: 10,
                                                  left: 10),
                                              child: Image.asset(
                                                  'assets/images/teachers_list.png'),
                                            ),
                                          ),
                                          Container(
                                              child: const Padding(
                                            padding: EdgeInsets.all(1),
                                            child: Text(
                                              'Teacher List',
                                              style: TextStyle(
                                                color: Color(0xff000000),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          )),
                                        ],
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                TeacherRegistration()),
                                      );
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(bottom: 10),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                        color: Color(0xffffffff),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              height: 50,
                                              width: 50,
                                              margin: EdgeInsets.only(
                                                  bottom: 0,
                                                  right: 10,
                                                  left: 10),
                                              child: Image.asset(
                                                  'assets/images/teacher_registration.png'),
                                            ),
                                          ),
                                          Container(
                                              child: const Padding(
                                            padding: EdgeInsets.all(1),
                                            child: Text(
                                              'Teacher Registration',
                                              style: TextStyle(
                                                color: Color(0xff000000),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w400,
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
                          ),
                        ],
                      ),
                    )))));
  }
}
