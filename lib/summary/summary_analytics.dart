import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/summaries_detail/attendance.dart';
import 'package:msrc/summaries_detail/community_involvement.dart';
import 'package:msrc/summaries_detail/enrollment.dart';
import 'package:msrc/summaries_detail/furniture.dart';
import 'package:msrc/summaries_detail/general_issues.dart';
import 'package:msrc/summaries_detail/grant.dart';
import 'package:msrc/summaries_detail/meetings.dart';
import 'package:msrc/summaries_detail/school_structure.dart';
import 'package:msrc/summaries_detail/sports_recreational.dart';
import 'package:msrc/summaries_detail/strands_covered.dart';
import 'package:msrc/summaries_detail/support.dart';
import 'package:msrc/summaries_detail/grant_summary.dart';
import 'package:msrc/summaries_detail/pupil_performance.dart';
import 'package:msrc/summaries_detail/record_books.dart';
import 'package:msrc/summaries_detail/student_attendance_summary.dart';
import 'package:msrc/summaries_detail/student_enrollment_summary.dart';
import 'package:msrc/summaries_detail/support.dart';
import 'package:msrc/summaries_detail/teacher_attendance.dart';
import 'package:msrc/summaries_detail/teacher_attendance_summary.dart';
import 'package:msrc/summaries_detail/text_books_summary.dart';
import 'package:msrc/summaries_detail/textbooks.dart';

import '../c.dart';
import '../models/school_class.dart';
import '../store.dart'; // import this

class SummaryAnalytics extends StatefulWidget {
  const SummaryAnalytics({Key? key}) : super(key: key);

  @override
  _SummaryAnalyticsState createState() => _SummaryAnalyticsState();
}

class _SummaryAnalyticsState extends State<SummaryAnalytics> {
  //Add strands covered --DONE
  //Change base url. make it dynamic --DONE

  List<SchoolClass> _classes = [];

  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    var classes = await Store.getSchoolClasses();
    setState(() {
      _classes = classes;
    });
  }

  final years = [
    '2019/2020',
    '2020/2021',
    '2021/2022',
    '2022/2023',
    '2023/2024',
    '2024/2025',
    '2025/2026',
    '2026/2027',
    '2027/2028',
    '2028/2029',
    '2029/2030',
    '2030/2031',
    '2031/2032',
    '2032/2033',
    '2033/2034',
    '2034/2035',
    '2035/2036',
    '2036/2037',
    '2037/2038',
    '2038/2039',
    '2039/2040',
  ];
  String? _currentYears = null;

  final terms = ['0', '1', '2', '3'];
  String? _currentTerms = null;

  final enrollments = [
    '',
    'Enrollment',
    'Attendance',
    'Teacher Attendance',
    "Grant and Support",
    'Text Books',
    'Pupil Performance',
    'Record Books',
    'Sports Recreational',
    'School Structure',
    'Strands Covered',
    'Furniture',
    'Community Involvement',
    'Meetings',
    'General Issues',
  ];

  String? _currentEnrollments = null;

  final weeks = [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '10',
    '11',
    '12',
    '13',
    '14',
    '15',
    '16',
    '17',
    '18',
    '19',
    '20'
  ];
  String? _currentWeek = null;

  final semesters = ['0', '1', '2'];
  String? _currentSemester = null;
  String? _currentSemesterWeeks = null;

  var loading = false;
  final _formKey = GlobalKey<FormState>();

  List errorBag = [];

  _submit() async {
    // if (!_formKey.currentState!.validate()) {
    // print("Invalid form input");
    // return;
    // }

    errorBag.clear();

    List<Map<String, String>> preview = [];

    setState(() {
      loading = true;
    });

    // showLoaderDialog(context);

    var token = await Store.getToken();
    var user = await Store.getUser();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);
    // var body = {};

    print("------------HERE-There-------------TOKEN --- $token");

    var dio = Store.dioRun();

    switch (_currentEnrollments) {
      case Enrollments:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);
        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/enrolments/${user.scopeId}?term=$_currentTerms&year=$_currentYears&week_number=$_currentWeek&semester_week_number=$_currentSemesterWeeks&semester=$_currentSemester",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => Enrollment(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;
      case Attendances:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);
        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/student-attendance/${user.scopeId}?term=$_currentTerms&year=$_currentYears&week_number=$_currentWeek&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => Attendance(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;
      case Teacher_Attendance:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);
        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/teacher-attendance/${user.scopeId}?term=$_currentTerms&year=$_currentYears&week_number=$_currentWeek&semester_week_number=$_currentSemesterWeeks&semester=$_currentSemester",
              options: options);
          Navigator.of(context).pop();
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => TeacherAttendance(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;
      case Text_Books:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);
        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/textbooks/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester_week_number=$_currentSemesterWeeks&semester=$_currentSemester",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => TextBooks(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            alertDialog(context, errorBag.toString(), status: 'Error');
            // alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;
      case Pupil_Performance:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);

        print(
            "QUERY PARAMETERS ----------- year :$_currentYears term : $_currentTerms semester_week_number : $_currentSemesterWeeks semester :$_currentSemester ");

        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/student/performance/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => PupilPerformance(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;
      case Record_Books:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);

        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/record-books/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => RecordBooks(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;

      // case Support:
      //   setState(() {
      //     loading = true;
      //   });
      //   //
      //   showLoaderDialog(context);
      //
      //   try {
      //     var res;
      //     res = await dio.get(
      //         "$BASE_URL/school/support/grant/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester_week_number=$_currentSemesterWeeks&semester=$_currentSemester",
      //         options: options);
      //     Navigator.pop(context);
      //     print("${res.data} ------------Data-------------");
      //
      //     if (res.data['success']) {
      //       await alertDialog(context, '${res.data}');
      //       Navigator.of(context).push(
      //         MaterialPageRoute(
      //           builder: (ctx) => Support(data: res.data['data']),
      //         ),
      //       );
      //     }
      //   } catch (e) {
      //     Navigator.pop(context);
      //     if (e is DioError) {
      //       if (e.response == null) {
      //         setState(() {
      //           errorBag.add(e.message);
      //           loading = false;
      //         });
      //         return;
      //       }
      //
      //       errorBag.add(e.response);
      //       // alertDialog(context, errorBag.toString(), status: 'Error');
      //       alertDialog(context, "No Data Found", status: 'Error');
      //     }
      //
      //     print("------ERROR------");
      //   }
      //
      //   setState(() {
      //     loading = false;
      //   });
      //   break;
      case Sports_Recreational:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);

        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/sportsfacilites/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => SportsRecreational(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;

      case School_Structure:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);
        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/structures/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => SchoolStructure(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;

      case Strands_Covered:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);
        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/${user.scopeId}/strands-covered?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => StrandsCovered(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;

      case Furniture:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);
        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/furniture/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => Furnitures(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;

      case Community_Involvements:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);

        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/community/involvements/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => CommunityInvolvement(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;

      case Meeting:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);

        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/meetings/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => Meetings(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;
      case General_Issues:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);

        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/generalissues/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => GeneralIssues(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: 'Error');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });
        break;
      case Grant_And_Support:
        setState(() {
          loading = true;
        });
        //
        showLoaderDialog(context);

        print(
            "--------------ID : ${user.scopeId} --- TERM: ${_currentTerms} ----YEAR ${_currentYears}"
            "---------WEEK: ${_currentWeek}");

        try {
          var res;
          res = await dio.get(
              "$BASE_URL/school/support/grant/${user.scopeId}?term=$_currentTerms&year=$_currentYears&semester=$_currentSemester&semester_week_number=$_currentSemesterWeeks",
              options: options);
          Navigator.pop(context);
          print("${res.data} ------------Data-------------");

          if (res.data['success'] && (res.data['data'] as List).isNotEmpty) {
            // await alertDialog(context, '${res.data}');
            // Navigator.pop(context);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => Grant(data: res.data['data']),
              ),
            );
          } else if ((res.data['data'] as List).isEmpty) {
            alertDialog(context, "No Data Found For Your Search", status: '');
          }
        } catch (e) {
          Navigator.pop(context);
          if (e is DioError) {
            if (e.response == null) {
              setState(() {
                errorBag.add(e.message);
                loading = false;
              });
              return;
            }

            errorBag.add(e.response);
            // alertDialog(context, errorBag.toString(), status: 'Error');
            alertDialog(context, "No Data Found", status: '');
          }

          print("------ERROR------");
        }

        setState(() {
          loading = false;
        });

        break;
      default:
        setState(() {
          loading = false;
        });
        break;
    }
  }

  // /school/teacher-attendance/1?term=1&year=2021&week_number=3

  // if (_currentEnrollments == "Teacher Attendance") {
  // var res = await dio.get(
  //     "$BASE_URL/school/teacher-attendance/1?term=$_currentTerms&year=$_currentYears&week_number=$_currentWeek",
  //     options: options);
  // Navigator.pop(context);
  // } else {
  // return;
  // }

  @override
  Widget build(BuildContext context) {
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
            'Summary',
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
                  value: 0,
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
                ),
              ],
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Container(
                color: const Color(0xff0a5b9a),
                child: Container(
                  alignment: Alignment.center,
                  child: const Padding(
                    padding: EdgeInsets.only(
                      left: 10,
                      right: 10,
                      top: 20,
                      bottom: 20,
                    ),
                    child: Text(
                      'View Submission',
                      style: TextStyle(
                        color: Color(0xffffffff),
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  left: 5,
                  right: 5,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                            child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            'Academic Year',
                            style: TextStyle(
                              color: Color(0xff000000),
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        )),
                        Container(
                          width: 150,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: DropdownButtonFormField<String>(
                              hint: const Text('Select'),
                              value: _currentYears,
                              items: years.map((year) {
                                return DropdownMenuItem(
                                  value: year,
                                  child: Text(
                                    '$year',
                                    style: const TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) =>
                                  setState(() => _currentYears = val),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              getTermWidget(),
              getTermWeekWidget(),
              ...getSemesterWidget(),
              // getSemesterWeekWidget(),
              getOptionsWidget(),
              Container(
                margin:
                    const EdgeInsets.only(top: 40, bottom: 20, left: 20, right: 20),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    // backgroundColor:const Color(0xff00c66f),
                    minimumSize: Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                      side: const BorderSide(color: Color(0xff00c66f)),
                    ),
                  ),
                  onPressed: _submit,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(
                            top: 8, right: 8, bottom: 8, left: 70),
                        child: Text(
                          'View Submissions',
                          style: TextStyle(
                            color: Color(0xffffffff),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.rotationY(math.pi),
                        child: new Icon(
                          Icons.reply,
                          color: const Color(0xffffffff),
                          size: 30.0,
                        ),
                      )
                    ],
                  ),
                ),
              ),

              // showTeacherAttendanceWidget(),
              // showTeacherClassManagementWidget(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> getSemesterWidget() {
    // var grade3 = _classes.any((element) => element.grade_id >= 3);
    // if (!grade3) return [SizedBox.shrink()];

    return [
      Container(
        margin: const EdgeInsets.only(
          left: 5,
          right: 5,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Academic Semester',
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )),
                Container(
                  width: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: DropdownButtonFormField<String>(
                      hint: const Text('Select'),
                      value: _currentSemester,
                      items: semesters.map((term) {
                        return DropdownMenuItem(
                          value: term,
                          child: Text(
                            '$term',
                            style: const TextStyle(
                              color: Color(0xff000000),
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) =>
                          setState(() => _currentSemester = val),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      Container(
        margin: const EdgeInsets.only(
          left: 5,
          right: 5,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Semester Week Number',
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )),
                Container(
                  width: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: DropdownButtonFormField<String>(
                      hint: const Text('Select'),
                      value: _currentSemesterWeeks,
                      items: weeks.map((week) {
                        return DropdownMenuItem(
                          value: week,
                          child: Text(
                            '$week',
                            style: const TextStyle(
                              color: Color(0xff000000),
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) =>
                          setState(() => _currentSemesterWeeks = val),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    ];
  }

  Widget getTermWeekWidget() {
    return Container(
      margin: const EdgeInsets.only(
        left: 5,
        right: 5,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Term Week Number',
                  style: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )),
              Container(
                width: 150,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButtonFormField<String>(
                    hint: const Text('Select'),
                    value: _currentWeek,
                    items: weeks.map((week) {
                      return DropdownMenuItem(
                        value: week,
                        child: Text(
                          '$week',
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _currentWeek = val),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget getTermWidget() {
    // var grade3 = _classes.any((element) => element.grade_id > 3);
    // if(!grade3) return SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(
        left: 5,
        right: 5,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Academic Term',
                  style: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )),
              Container(
                width: 150,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButtonFormField<String>(
                    value: _currentTerms,
                    hint: const Text('Select'),
                    items: terms.map((term) {
                      return DropdownMenuItem(
                        value: term,
                        child: Text(
                          '$term',
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _currentTerms = val),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget getOptionsWidget() {
    // var grade3 = _classes.any((element) => element.grade_id > 3);
    // if(!grade3) return SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(
        left: 5,
        right: 5,
      ),
      child: Column(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  alignment: Alignment.topLeft,
                  margin: const EdgeInsets.only(top: 20),
                  child: const Padding(
                    padding: EdgeInsets.only(left: 4.0, right: 4.0),
                    child: Text(
                      'Category',
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  )),
              Container(
                child: Padding(
                  padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                  child: DropdownButtonFormField<String>(
                    value: _currentEnrollments,
                    hint: const Text('Select'),
                    items: enrollments.map((option) {
                      return DropdownMenuItem(
                        value: option,
                        child: Text(
                          '$option',
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) =>
                        setState(() => _currentEnrollments = val),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
