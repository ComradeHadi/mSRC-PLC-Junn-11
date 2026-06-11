import "package:flutter/material.dart";
import 'package:msrc/books_and_records/books_and_records.dart';
import 'package:msrc/community_involvment/community_involvment.dart';
import 'package:msrc/furniture/furniture.dart';
import 'package:msrc/general_issues/general_issues.dart';
import 'package:msrc/grant/grant.dart';
import 'package:msrc/meetings/meetings.dart';
import 'package:msrc/number_of_textbooks/number_of_textbooks.dart';
import 'package:msrc/pupil_performance/pupil_performance.dart';
import 'package:msrc/recreation/recreation.dart';
import 'package:msrc/sanitation/sanitation.dart';
import 'package:msrc/security/security.dart';
import 'package:msrc/set_term_details/set_term_details.dart';
import 'package:msrc/strands_covered/strands_covered.dart';
import 'package:msrc/structure/structure.dart';

class TermlyReport extends StatefulWidget {
  const TermlyReport({Key? key}) : super(key: key);

  @override
  _TermlyReportState createState() => _TermlyReportState();
}

class _TermlyReportState extends State<TermlyReport> {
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
                'SRC Termly',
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
                                builder: (context) => SetTermDetails()),
                          );
                        },
                        child: Container(
                          alignment: Alignment.topLeft,
                          margin: EdgeInsets.only(top: 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: const Padding(
                            padding:
                                EdgeInsets.only(top: 15, bottom: 15, left: 20),
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Term Details',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 22,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => NumberOfTextBooks()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Number of Textbooks',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => PupilPerformance()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Pupil Performance',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                            MaterialPageRoute(builder: (context) => Meetings()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Meetings',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                            MaterialPageRoute(builder: (context) => Grant()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Grant',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => Sanitation()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Sanitation',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                            MaterialPageRoute(builder: (context) => Security()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Security',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => Recreation()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Recreation',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => Structure()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'School Structure',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => StrandsCovered()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Strands Covered',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => Furniture()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Furniture',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => BooksAndRecord()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Books and Records',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => CommunityInvolvement()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'Community Involvement',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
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
                                builder: (context) => GeneralIssues()),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 0, bottom: 10),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0),
                            color: Color(0xffffffff),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, bottom: 15, left: 20),
                            child: const Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                              ),
                              child: Text(
                                'General Issues',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ))));
  }
}
