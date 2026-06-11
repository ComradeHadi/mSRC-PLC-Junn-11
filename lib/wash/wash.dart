import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/set_week_details/set_week_details.dart';

import '../c.dart';
import '../store.dart';

class Wash extends StatefulWidget {
  const Wash({Key? key}) : super(key: key);

  @override
  _WashState createState() => _WashState();
}

class _WashState extends State<Wash> {
  String _currentTermWeeks = '';
  String _current_term = '';

  String _currentSemesterWeeks = '';
  String _current_semester = '';
  String _current_year = '';

  bool isChecked = false;

  final indicator_one = ['YES', 'NO'];
  String? _currentIndicatorOne = 'NO';

  final indicator_two = ['YES', 'NO'];
  String? _currentIndicatorTwo = 'NO';

  final indicator_three = ['YES', 'NO'];
  String? _currentIndicatorThree = 'NO';

  final indicator_four = ['YES', 'NO'];
  String? _currentIndicatorFour = 'NO';

  final indicator_five = ['YES', 'NO'];
  String? _currentIndicatorFive = 'NO';

  final indicator_six = ['YES', 'NO'];
  String? _currentIndicatorSix = 'NO';

  final indicator_seven = ['YES', 'NO'];
  String? _currentIndicatorSeven = 'NO';

  final indicator_eight = ['YES', 'NO'];
  String? _currentIndicatorEight = 'NO';

  final indicator_nine = ['YES', 'NO'];
  String? _currentIndicatorNine = 'NO';

  final indicator_ten = ['YES', 'NO'];
  String? _currentIndicatorTen = 'NO';

  final indicator_eleven = ['YES', 'NO'];
  String? _currentIndicatorEleven = 'NO';

  final indicator_twelve = ['YES', 'NO'];
  String? _currentIndicatorTwelve = 'NO';

  final indicator_thirteen = ['YES', 'NO'];
  String? _currentIndicatorThirteen = 'NO';

  final indicator_fourteen = ['YES', 'NO'];
  String? _currentIndicatorFourteen = 'NO';

  final indicator_fifteen = ['YES', 'NO'];
  String? _currentIndicatorFifteen = 'NO';

  final indicator_sixteen = ['YES', 'NO'];
  String? _currentIndicatorSixteen = 'NO';

  final indicator_seventeen = ['YES', 'NO'];
  String? _currentIndicatorSeventeen = 'NO';

  final indicator_eighteen = ['YES', 'NO'];
  String? _currentIndicatorEighteen = 'NO';

  final indicator_nineteen = ['YES', 'NO'];
  String? _currentIndicatorNineteen = 'NO';

  final indicator_twenty = ['YES', 'NO'];
  String? _currentIndicatorTwenty = 'NO';

  final availability = ['Available', 'Not Functioning', 'Not Available'];

  // final _quantity = ['Well','Pipe borne','Stream', 'Bore hole'];
  String? _currentToilet;
  String? _currentUrinal;
  String? _currentWater;
  String? _currentBucket;
  String? _currentChangingRoom;

  // String? _currentAvailabilities;
  // final frequency = ['1','2','3','4'];
  // String? _currentFrequencies= '1';

  List? _problems = [];

  String? _bathroomOrUrinals;
  bool _isBathroomOrUrinals = false;

  String? _sanitation;
  bool _isSanitation = false;

  String? _water;
  bool _isWater = false;

  String? _safetyIssues;
  bool _isSafetyIssues = false;

  String? _classroom;
  bool _isClassroom = false;

  String? _area0rEquipmentForSports;
  bool _isArea0rEquipmentForSports = false;

  String? _ventilation;
  bool _isVentilation = false;

  String? _pupilsOrTeacherFurniture;
  bool _isPupilsOrTeacherFurniture = false;

  String? _other;
  bool _isOther = false;

  String? _noneOrNoProblem;
  bool _isNoneOrNoProblem = false;

  //
  List? _isMultigrade = [];
  bool _isP1 = false;
  bool _isP2 = false;
  bool _isP3 = false;
  bool _isP4 = false;
  bool _isP5 = false;
  bool _isP6 = false;
  bool _isJHS1 = false;
  bool _isJHS2 = false;
  bool _isJHS3 = false;

  List? _levelRunningShift = [];
  bool _isJHS = false;
  bool _isPrimary = false;

  String? cohosting;

  String? _schoolIs;

  String? _vehicleAccess;

  String? _vehicleAccessIfYes;

  String? _handWashingFacility;

  String? _playground;

  //
  List? _recordBooks = [];
  bool _isAdmissionRegister = false;
  bool _isInventory = false;
  bool _isTeacherAttendance = false;
  bool _isClassRegister = false;
  bool _isLogBook = false;
  bool _isVisitorsBook = false;
  bool _isFinancialRecordBook = false;

  //
  List? _equipments = [];
  bool _isDesktopAdmin = false;
  bool _isLaptopAdmin = false;
  bool _isLaptopTeachers = false;
  bool _isDesktopStudents = false;
  bool _isLaptopStudents = false;
  bool _isLibraryBooks = false;
  bool _isPrinters = false;
  bool _isStaff = false;
  bool _isMovementBook = false;

  //
  List? _urinals;
  bool _isBoysUrinals = false;
  bool _isGirlsUrinals = false;
  bool _isTeachersUrinals = false;

  //
  List? _toilets;
  bool _isBoysToilets = false;
  bool _isGirlsToilets = false;
  bool _isTeachersToilets = false;

  List<List<TextEditingController>> controllers = [];
  List<List<TextEditingController>> comment_controllers = [];

  Widget _buildSection(String title) {
    return Container(
      color: const Color(0xffefefef),
      child: Container(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.only(
              left: 10,
              right: 10,
              top: 15,
              bottom: 15,
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Color(0xff0a5b9a),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          )),
    );
  }

  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    var weekDetail = await Store.getCurrentWeekDetail();

    for (int i = 0; i <= 4; i++) {
      List<TextEditingController> list = [];
      list.insert(0, TextEditingController());
      list.insert(1, TextEditingController());
      list.insert(2, TextEditingController());
      list.insert(3, TextEditingController());
      controllers.insert(i, list);
    }

    for (int i = 0; i < 1; i++) {
      List<TextEditingController> list = [];
      list.insert(0, TextEditingController());
      list.insert(1, TextEditingController());
      list.insert(2, TextEditingController());
      list.insert(3, TextEditingController());
      list.insert(4, TextEditingController());
      list.insert(5, TextEditingController());
      list.insert(6, TextEditingController());
      list.insert(7, TextEditingController());
      list.insert(8, TextEditingController());
      list.insert(9, TextEditingController());
      list.insert(10, TextEditingController());
      list.insert(11, TextEditingController());
      list.insert(12, TextEditingController());
      list.insert(13, TextEditingController());
      list.insert(14, TextEditingController());
      list.insert(15, TextEditingController());
      list.insert(16, TextEditingController());
      list.insert(17, TextEditingController());
      list.insert(18, TextEditingController());
      list.insert(19, TextEditingController());
      list.insert(20, TextEditingController());
      list.insert(21, TextEditingController());
      list.insert(22, TextEditingController());
      list.insert(23, TextEditingController());
      list.insert(24, TextEditingController());
      list.insert(25, TextEditingController());
      list.insert(26, TextEditingController());
      list.insert(27, TextEditingController());
      list.insert(28, TextEditingController());
      list.insert(29, TextEditingController());
      list.insert(30, TextEditingController());
      list.insert(31, TextEditingController());
      list.insert(32, TextEditingController());
      list.insert(33, TextEditingController());
      comment_controllers.insert(i, list);
    }

    var school = await Store.getSchool();
    print("---------------------${school}--------------SCHOOL------");
    if (weekDetail['term_week'] == null ||
        weekDetail['sem_week'] == null ||
        weekDetail['year'] == null ||
        weekDetail['term_days'] == null ||
        weekDetail['sem_days'] == null) {
      await alertDialog(context, 'Please set weekly details');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SetWeekDetails()),
      );
    }

    setState(() {
      _current_term = weekDetail['term']!;
      _current_semester = weekDetail['sem']!;
      _current_year = weekDetail['year']!;

      _currentTermWeeks = weekDetail['term_week']!;
      _currentSemesterWeeks = weekDetail['sem_week']!;
    });
  }

  var loading = false;
  List errorBag = [];

  submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    print(comment_controllers[0][0].text);
    // print(controllers[0][1].text);
    // print(controllers[0][2].text);
    // print(controllers[0][3].text);
    // print(controllers[1][0].text);
    // print(controllers[1][1].text);
    // print(controllers[1][2].text);
    // print(controllers[1][3].text);
    // print(controllers[2][0].text);
    // print(controllers[2][1].text);
    // print(controllers[2][2].text);
    // print(controllers[2][3].text);

    print("------------------submiting------------");

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var survey_object = [];

    survey_object.addAll([
      {
        "question_id": 1,
        "question":
            "Is there safe drinking water in the school (water from a borehole, standpipe, dug wells, water reservoirs or filtered water, rain harvesting)?",
        "answer": _currentIndicatorOne,
        "comment":comment_controllers[0][0].text,
      },
      {
        "question_id": 2,
        "question":
            "Is there water for other purposes on the school compound, such as handwashing, cleaning etc.? ",
        "answer": _currentIndicatorTwo,
        "comment":comment_controllers[0][1].text,
      },
      {
        "question_id": 3,
        "question":
            "Are there separate toilets for boys and girls in the school?",
        "answer": _currentIndicatorThree,
        "comment":comment_controllers[0][2].text,
      },
      {
        "question_id": 4,
        "question":
            "Are there adequate toilets (in terms of the pupil: cubicle ratio) for boys in the school?",
        "answer": _currentIndicatorFour,
        "comment":comment_controllers[0][3].text,
      },
      {
        "question_id": 5,
        "question": "Is there a urinal in the school?",
        "answer": _currentIndicatorFive,
        "comment":comment_controllers[0][4].text,
      },
      {
        "question_id": 6,
        "question":
            "Does the school urinal provide adequate privacy for girls?",
        "answer": _currentIndicatorSix,
        "comment":comment_controllers[0][5].text,
      },
      {
        "question_id": 7,
        "question":
            "Is the school toilet clean and accessible to pupils and students?",
        "answer": _currentIndicatorSeven,
        "comment":comment_controllers[0][6].text,
      },
      {
        "question_id": 8,
        "question": "Is the school toilet disability-friendly?",
        "answer": _currentIndicatorEight,
        "comment":comment_controllers[0][7].text,
      },
      {
        "question_id": 9,
        "question":
            "Does the girls’ toilet have a changing room to provide privacy and security for girls, especially during menstruation?",
        "answer": _currentIndicatorNine,
        "comment":comment_controllers[0][8].text,
      },
      {
        "question_id": 10,
        "question":
            "Are there soap and water available to observe hygiene and sanitation??",
        "answer": _currentIndicatorTen,
        "comment":comment_controllers[0][9].text,
      },
      {
        "question_id": 11,
        "question": "Does the school have a final refuse disposal site?",
        "answer": _currentIndicatorEleven,
        "comment":comment_controllers[0][10].text,
      },
      {
        "question_id": 12,
        "question":
            "Do children wash their hands with soap at critical times (after visiting the toilet, after cleaning, after playing and before eating)?",
        "answer": _currentIndicatorTwelve,
        "comment":comment_controllers[0][11].text,
      },
      {
        "question_id": 13,
        "question": "Do children learn about HIV & AIDS in school?",
        "answer": _currentIndicatorThirteen,
        "comment":comment_controllers[0][12].text,
      },
      {
        "question_id": 14,
        "question":
            "'Does the school have facilities and equipment for sports and play?",
        "answer": _currentIndicatorFourteen,
        "comment":comment_controllers[0][13].text,
      },
      {
        "question_id": 15,
        "question": "Are teachers integrating Health and Hygiene in teaching?",
        "answer": _currentIndicatorFifteen,
        "comment":comment_controllers[0][14].text,
      },
      //
      {
        "question_id": 16,
        "question": "Is there a fully stocked first aid box?",
        "answer": _currentIndicatorSixteen,
        "comment":comment_controllers[0][15].text,
      },
      {
        "question_id": 17,
        "question": "Are dust bins in use?",
        "answer": _currentIndicatorSeventeen,
        "comment":comment_controllers[0][16].text,
      },
      {
        "question_id": 18,
        "question": "Do teachers wash their hands with soap and water?",
        "answer": _currentIndicatorEighteen,
        "comment":comment_controllers[0][17].text,
      },
      {
        "question_id": 19,
        "question":
            "Is the school compound clean, safe and can children play safely?",
        "answer": _currentIndicatorNineteen,
        "comment":comment_controllers[0][18].text,
      },
      {
        "question_id": 20,
        "question":
            "Do vulnerable children (e.g. children with disabilities, orphans) receive guidance, special support at school?",
        "answer": _currentIndicatorTwenty,
        "comment":comment_controllers[0][19].text,
      },

      {
        "question_id": 21,
        "question": "Toilet (Seat/Cubicle)",
        "answer": _currentToilet
      },
      {
        "question_id": 22,
        "question": "Urinal",
        "answer": _currentUrinal,
      },
      {
        "question_id": 23,
        "question": "Water",
        "answer": _currentWater,
      },
      {
        "question_id": 24,
        "question": "Veronica Bucket",
        "answer": _currentBucket
      },
      {
        "question_id": 25,
        "question": "Changing Rooms",
        "answer": _currentChangingRoom
      },
      //
      {
        "question_id": 26,
        "question": "Items that have problems",
        "answer": _problems,
        "comment": comment_controllers[0][25].text,
      },

      {
        "question_id": 27,
        "question": "Classes involved with multigrade level",
        "answer": _isMultigrade,
        "comment":comment_controllers[0][26].text,
      },

      {
        "question_id": 28,
        "question": "Levels running shift",
        "answer": _levelRunningShift,
        "comment":comment_controllers[0][27].text,
      },

      {
        "question_id": 29,
        "question":
            "Is your school one of two DIFFERENT schools making use of the same building? (Co-hosting)?",
        "answer": cohosting,
        "comment":comment_controllers[0][20].text,
      },
      {
        "question_id": 30,
        "question":
            "Is your school boys only, girls only or co-educational/mixed",
        "answer": _schoolIs,
        "comment":comment_controllers[0][28].text,
      },
      {
        "question_id": 31,
        "question": "Can a vehicle access your school?",
        "answer": _vehicleAccess,
        "comment":comment_controllers[0][21].text,
      },
      {
        "question_id": 32,
        "question": "If YES, what is the road made of?",
        "answer": _vehicleAccessIfYes,
        "comment":comment_controllers[0][22].text,
      },
      {
        "question_id": 33,
        "question": "Does your school have a Hand washing facility?",
        "answer": _handWashingFacility,
        "comment":comment_controllers[0][23].text,
      },
      {
        "question_id": 34,
        "question": "Record books available at your school",
        "answer": _recordBooks,
        "comment":comment_controllers[0][29].text,
      },
      {
        "question_id": 35,
        "question": "Functional equipment/materials available at your school",
        "answer": _equipments,
        "comment":comment_controllers[0][30].text,
      },
      {
        "qusetion_id": 36,
        "question": "Does the school have a playground?",
        "answer": _playground,
        "comment":comment_controllers[0][24].text,
      },
      {
        "qusetion_id": 37,
        "question": "Sum of Pupils in creche",
        "answer": controllers[0][0].text
      },
      {
        "question_id": 38,
        "question": "Sum of Pupils in KG",
        "answer": controllers[0][1].text
      },
      {
        "question_id": 39,
        "question": "Sum of Pupils in Primary",
        "answer": controllers[0][2].text
      },
      {
        "question_id": 40,
        "question": "Sum of Pupils in JHS",
        "answer": controllers[0][3].text
      },
      //
      {
        "question_id": 41,
        "question": "Sum of Teachers in creche",
        "answer": controllers[1][0].text
      },
      {
        "question_id": 42,
        "question": "Sum of Teachers in KG",
        "answer": controllers[1][1].text
      },
      {
        "question_id": 43,
        "question": "Sum of Teachers in Primary",
        "answer": controllers[1][2].text
      },
      {
        "quaetions_id": 44,
        "question": "Sum of Teachers in JHS",
        "answer": controllers[1][3].text
      },

      //
      {
        "quaetions_id": 45,
        "question": "Sum of Classrooms in creche",
        "answer": controllers[2][0].text
      },
      {
        "question_id": 46,
        "question": "Sum of Classrooms in KG",
        "answer": controllers[2][1].text
      },
      {
        "question_id": 47,
        "question": "Sum of Classrooms in Primary",
        "answer": controllers[2][2].text
      },
      {
        "question_id": 48,
        "question": "Sum of Classrooms in JHS",
        "answer": controllers[2][3].text
      },
      // {
      //   "question_id": 49,
      //   "question": "How many indivi",
      //   "answer": controllers[2][3].text
      // },
      // {
      //   "question_id": 50,
      //   "question": "Sum of Classrooms in JHS",
      //   "answer": controllers[2][3].text
      // },
    ]);

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var body = {
      "week": _currentTermWeeks,
      "term": _current_term,
      "semester": _current_semester,
      "year": _current_year,
      "semester_week_number": _currentSemesterWeeks,
      "survey_object": survey_object
    };

    print("BODY $body");

    var dio = Store.dioRun();
    try {
      print("HERE1");
      var res =
          await dio.post("$BASE_URL/wash/survey", data: body, options: options);
      print("HERE2");
      Navigator.pop(context);
      if (res.data['success']) {
        print("RESPONSE DATA ${res.data}");
        await alertDialog(context, 'WASH data submitted successfully');
        Navigator.pop(context);
      }
    } catch (e) {
      print("HERE 3");
      Navigator.pop(context);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        print(e.response);
        errorBag.add(e.response);
        alertDialog(context, errorBag.toString(), status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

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
            'WASH',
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
        body: SingleChildScrollView(
          child: Form(
            child: Column(
              children: <Widget>[
                Container(
                  color: const Color(0xff0a5b9a),
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 10,
                        right: 10,
                        top: 15,
                        bottom: 15,
                      ),
                      child: Text(
                        'WASH Indicators for mSRC',
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
                _buildSection("GENERAL"),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      ' Is there safe drinking water in the school (water from a borehole, standpipe, dug wells, water reservoirs or filtered water, rain harvesting)?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorOne,
                                  items: indicator_one.map((indicator_one) {
                                    return DropdownMenuItem(
                                      value: indicator_one,
                                      child: Text(
                                        '$indicator_one',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorOne = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][0],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 15,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'Is there water for other purposes on the school compound, such as handwashing, cleaning etc.? ',
                                    style: TextStyle(
                                      color: Color(0xff0a5b9a),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorTwo,
                                  items: indicator_two.map((indicator_two) {
                                    return DropdownMenuItem(
                                      value: indicator_two,
                                      child: Text(
                                        '$indicator_two',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorTwo = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][1],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Are there separate toilets for boys and girls in the school?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorThree,
                                  items: indicator_three.map((indicator_three) {
                                    return DropdownMenuItem(
                                      value: indicator_three,
                                      child: Text(
                                        '$indicator_three',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorThree = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][2],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Are there adequate toilets (in terms of the pupil: cubicle ratio) for boys in the school?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorFour,
                                  items: indicator_four.map((indicator_four) {
                                    return DropdownMenuItem(
                                      value: indicator_four,
                                      child: Text(
                                        '$indicator_four',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorFour = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][3],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Is there a urinal in the school?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorFive,
                                  items: indicator_five.map((indicator_five) {
                                    return DropdownMenuItem(
                                      value: indicator_five,
                                      child: Text(
                                        '$indicator_five',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorFive = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][4],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Does the school urinal provide adequate privacy for girls?  ',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorSix,
                                  items: indicator_six.map((indicator_six) {
                                    return DropdownMenuItem(
                                      value: indicator_six,
                                      child: Text(
                                        '$indicator_six',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorSix = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][5],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                      flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Is the school toilet clean and accessible to pupils and students?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorSeven,
                                  items: indicator_seven.map((indicator_seven) {
                                    return DropdownMenuItem(
                                      value: indicator_seven,
                                      child: Text(
                                        '$indicator_seven',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorSeven = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][6],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                      flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Is the school toilet disability-friendly? ',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorEight,
                                  items: indicator_eight.map((indicator_eight) {
                                    return DropdownMenuItem(
                                      value: indicator_eight,
                                      child: Text(
                                        '$indicator_eight',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorEight = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][7],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Does the girls’ toilet have a changing room to provide privacy and security for girls, especially during menstruation?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorNine,
                                  items: indicator_nine.map((indicator_nine) {
                                    return DropdownMenuItem(
                                      value: indicator_nine,
                                      child: Text(
                                        '$indicator_nine',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorNine = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][8],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Are there soap and water available to observe hygiene and sanitation?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorTen,
                                  items: indicator_ten.map((indicator_ten) {
                                    return DropdownMenuItem(
                                      value: indicator_ten,
                                      child: Text(
                                        '$indicator_ten',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorTen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][9],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                      flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Does the school have a final refuse disposal site?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorEleven,
                                  items: indicator_eleven.map((indicator_eleven) {
                                    return DropdownMenuItem(
                                      value: indicator_eleven,
                                      child: Text(
                                        '$indicator_eleven',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorEleven = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][10],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                      flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Do children wash their hands with soap at critical times (after visiting the toilet, after cleaning, after playing and before eating)?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorTwelve,
                                  items: indicator_twelve.map((indicator_twelve) {
                                    return DropdownMenuItem(
                                      value: indicator_twelve,
                                      child: Text(
                                        '$indicator_twelve',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorTwelve = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][11],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 15,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'Do children learn about HIV & AIDS in school?',
                                    style: TextStyle(
                                      color: Color(0xff0a5b9a),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorThirteen,
                                  items: indicator_thirteen.map((indicator_thirteen) {
                                    return DropdownMenuItem(
                                      value: indicator_thirteen,
                                      child: Text(
                                        '$indicator_thirteen',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorThirteen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][12],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                      flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Does the school have facilities and equipment for sports and play?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorFourteen,
                                  items: indicator_fourteen.map((indicator_fourteen) {
                                    return DropdownMenuItem(
                                      value: indicator_fourteen,
                                      child: Text(
                                        '$indicator_fourteen',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorFourteen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][13],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                      flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Are teachers integrating Health and Hygiene in teaching?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorFifteen,
                                  items: indicator_fifteen.map((indicator_fifteen) {
                                    return DropdownMenuItem(
                                      value: indicator_fifteen,
                                      child: Text(
                                        '$indicator_fifteen',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorFifteen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][14],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                _buildSection("WATER / SANITATION"),
                Container(
                  margin: const EdgeInsets.only(bottom: 10, top: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                  child: const Padding(
                                padding: EdgeInsets.only(bottom: 10),
                                child: Text(
                                  'Facility',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 12,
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                  child: const Padding(
                                padding: EdgeInsets.only(bottom: 10),
                                child: Text(
                                  'Availability',
                                  style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 12,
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
                Container(
                  margin: const EdgeInsets.only(bottom: 10, top: 10, left: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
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
                                  'Toilet (Seat/Cubicle)',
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
                          margin: const EdgeInsets.only(right: 15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 10, left: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child: DropdownButtonFormField<String>(
                                    value: _currentToilet,
                                    items: availability.map((availability) {
                                      return DropdownMenuItem(
                                        value: availability,
                                        child: Text(
                                          '$availability',
                                          style: const TextStyle(
                                            color: Color(0xff000000),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) =>
                                        setState(() => _currentToilet = val),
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
                Container(
                  margin: const EdgeInsets.only(bottom: 10, top: 10, left: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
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
                                  'Urinal',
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
                          margin: const EdgeInsets.only(right: 15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 10, left: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child: DropdownButtonFormField<String>(
                                    value: _currentUrinal,
                                    items: availability.map((availability) {
                                      return DropdownMenuItem(
                                        value: availability,
                                        child: Text(
                                          '$availability',
                                          style: const TextStyle(
                                            color: Color(0xff000000),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) =>
                                        setState(() => _currentUrinal = val),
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
                Container(
                  margin: const EdgeInsets.only(bottom: 10, top: 10, left: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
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
                                  'Water',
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
                          margin: const EdgeInsets.only(right: 15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 10, left: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child: DropdownButtonFormField<String>(
                                    value: _currentWater,
                                    items: availability.map((availability) {
                                      return DropdownMenuItem(
                                        value: availability,
                                        child: Text(
                                          '$availability',
                                          style: const TextStyle(
                                            color: Color(0xff000000),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) =>
                                        setState(() => _currentWater = val),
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
                Container(
                  margin: const EdgeInsets.only(bottom: 10, top: 10, left: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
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
                                  'Veronica Buckets',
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
                          margin: const EdgeInsets.only(right: 15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 10, left: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child: DropdownButtonFormField<String>(
                                    value: _currentBucket,
                                    items: availability.map((availability) {
                                      return DropdownMenuItem(
                                        value: availability,
                                        child: Text(
                                          '$availability',
                                          style: const TextStyle(
                                            color: Color(0xff000000),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) =>
                                        setState(() => _currentBucket = val),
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
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 10, top: 10, left: 15),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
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
                                      'Changing Rooms',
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
                              margin: const EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin:
                                        const EdgeInsets.only(right: 10, left: 10),
                                    child: Padding(
                                      padding: const EdgeInsets.all(0),
                                      child: DropdownButtonFormField<String>(
                                        value: _currentChangingRoom,
                                        items: availability.map((availability) {
                                          return DropdownMenuItem(
                                            value: availability,
                                            child: Text(
                                              '$availability',
                                              style: const TextStyle(
                                                color: Color(0xff000000),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (val) => setState(
                                            () => _currentChangingRoom = val),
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
                ),
                _buildSection("FACILITIES"),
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
                            margin: const EdgeInsets.only(right: 15),
                            child: Container(
                              alignment: Alignment.topLeft,
                              child: const Padding(
                                padding: EdgeInsets.only(
                                  left: 10,
                                  right: 10,
                                  top: 15,
                                  bottom: 10,
                                ),
                                child: Text(
                                  'Were there any problems with the following? If yes, tick all that apply;',
                                  style: TextStyle(
                                    color: Color(0xff0a5b9a),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            child: Column(
                              children: [
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isBathroomOrUrinals,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isBathroomOrUrinals = value!;
                                            });
                                            if (_isBathroomOrUrinals) {
                                              _problems!
                                                  .add("Bathrooms or urinals");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!
                                                  .remove("Bathrooms or urinals");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('Bathrooms or urinals')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isSanitation,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isSanitation = value!;
                                            });
                                            if (_isSanitation) {
                                              _problems!.add("Sanitation");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove("Sanitation");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('Sanitation')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isWater,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isWater = value!;
                                            });
                                            if (_isWater) {
                                              _problems!.add("Water");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove("Water");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('Water')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isSafetyIssues,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isSafetyIssues = value!;
                                            });
                                            if (_isSafetyIssues) {
                                              _problems!.add(
                                                  "Safety Issues or hazards to repair");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove(
                                                  "Safety Issues or hazards to repair");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text(
                                            'Safety issues or hazards to repair ')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isClassroom,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isClassroom = value!;
                                            });
                                            if (_isClassroom) {
                                              _problems!.add("Classroom");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove("Classroom");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('Classroom')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isArea0rEquipmentForSports,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isArea0rEquipmentForSports = value!;
                                            });
                                            if (_isArea0rEquipmentForSports) {
                                              _problems!.add(
                                                  "Area or equipment for sports/play");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove(
                                                  "Area or equipment for sports/play");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text(
                                            'Area or equipment for sports/play')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isVentilation,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isVentilation = value!;
                                            });
                                            if (_isVentilation) {
                                              _problems!.add("Ventilation");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove("Ventilation");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('Ventilation')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isPupilsOrTeacherFurniture,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isPupilsOrTeacherFurniture = value!;
                                            });
                                            if (_isPupilsOrTeacherFurniture) {
                                              _problems!.add(
                                                  "Pupils or Teacher Furniture");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove(
                                                  "Pupils or Teacher Furniture");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('Pupils or Teacher Furniture')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isOther,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isOther = value!;
                                            });
                                            if (_isOther) {
                                              _problems!.add({"Others": "Yes"});
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove({"Others": "Yes"});
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('Others')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isNoneOrNoProblem,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isNoneOrNoProblem = value!;
                                            });
                                            if (_isNoneOrNoProblem) {
                                              _problems!.add("None, no problem");
                                              print("FIRST $_problems");
                                            } else {
                                              _problems!.remove("None, no problem");
                                              print("FIRST $_problems");
                                            }
                                          },
                                        ),
                                        const Text('None, no problem')
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller:comment_controllers[0][25],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                      flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Is there a fully stocked first aid box',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorSixteen,
                                  items: indicator_sixteen.map((indicator_sixteen) {
                                    return DropdownMenuItem(
                                      value: indicator_sixteen,
                                      child: Text(
                                        '$indicator_sixteen',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorSixteen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][15],
                                  keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Are dust bins in use',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorSeventeen,
                                  items:
                                      indicator_seventeen.map((indicator_seventeen) {
                                    return DropdownMenuItem(
                                      value: indicator_seventeen,
                                      child: Text(
                                        '$indicator_seventeen',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) => setState(
                                      () => _currentIndicatorSeventeen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][16],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Do teachers wash their hands with soap and water',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorEighteen,
                                  items: indicator_eighteen.map((indicator_eighteen) {
                                    return DropdownMenuItem(
                                      value: indicator_eighteen,
                                      child: Text(
                                        '$indicator_eighteen',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorEighteen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][17],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Is the school compound clean, safe and can children play safely?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorNineteen,
                                  items: indicator_nineteen.map((indicator_nineteen) {
                                    return DropdownMenuItem(
                                      value: indicator_nineteen,
                                      child: Text(
                                        '$indicator_nineteen',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorNineteen = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][18],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 20,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex:3,
                            child: Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 15,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Do vulnerable children (e.g. children with disabilities, orphans) receive guidance, special support at school?',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Expanded(
                               child: Container(
                              margin: const EdgeInsets.only(right: 10, left: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: DropdownButtonFormField<String>(
                                  value: _currentIndicatorTwenty,
                                  items: indicator_twenty.map((indicator_twenty) {
                                    return DropdownMenuItem(
                                      value: indicator_twenty,
                                      child: Text(
                                        '$indicator_twenty',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) =>
                                      setState(() => _currentIndicatorTwenty = val),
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
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][19],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                _buildSection("SCHOOL PROFILE AND ORGANIZATION"),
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
                            margin: const EdgeInsets.only(right: 15),
                            child: Container(
                                alignment: Alignment.topLeft,
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 15,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'Indicate with a tick classes involved in Multigrade by level;',
                                    style: TextStyle(
                                      color: Color(0xff0a5b9a),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                )),
                          ),
                          Container(
                            child: Column(
                              children: [
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isP1,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isP1 = value!;
                                            });
                                            if (_isP1) {
                                              _isMultigrade!.add("P1");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("P1");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('P1')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isP2,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isP2 = value!;
                                            });
                                            if (_isP2) {
                                              _isMultigrade!.add("P2");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("P2");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('P2')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isP3,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isP3 = value!;
                                            });
                                            if (_isP3) {
                                              _isMultigrade!.add("P3");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("P3");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('P3')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isP4,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isP4 = value!;
                                            });
                                            if (_isP4) {
                                              _isMultigrade!.add("P4");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("P4");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('P4')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isP5,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isP5 = value!;
                                            });
                                            if (_isP5) {
                                              _isMultigrade!.add("P5");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("P5");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('P5')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isP6,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isP6 = value!;
                                            });
                                            if (_isP6) {
                                              _isMultigrade!.add("P6");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("P6");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('P6')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isJHS1,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isJHS1 = value!;
                                            });
                                            if (_isJHS1) {
                                              _isMultigrade!.add("JHS1");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("JHS1");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('JHS 1')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isJHS2,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isJHS2 = value!;
                                            });
                                            if (_isJHS2) {
                                              _isMultigrade!.add("JHS2");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("JHS2");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('JHS 2')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isJHS3,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isJHS3 = value!;
                                            });
                                            if (_isJHS3) {
                                              _isMultigrade!.add("JHS3");
                                              print("FIRST $_isMultigrade");
                                            } else {
                                              _isMultigrade!.remove("JHS3");
                                              print("FIRST $_isMultigrade");
                                            }
                                          },
                                        ),
                                        const Text('JHS 3')
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller:comment_controllers[0][26],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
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
                            margin: const EdgeInsets.only(right: 15),
                            child: Container(
                                alignment: Alignment.topLeft,
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 15,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'Which of these levels run shift system in your school?',
                                    style: TextStyle(
                                      color: Color(0xff0a5b9a),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                )),
                          ),
                          Container(
                            child: Row(
                              children: [
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isPrimary,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isPrimary = value!;
                                            });
                                            if (_isPrimary) {
                                              _levelRunningShift!.add("Primary");
                                              print("FIRST $_levelRunningShift");
                                            } else {
                                              _levelRunningShift!.remove("Primary");
                                              print("FIRST $_levelRunningShift");
                                            }
                                          },
                                        ),
                                        const Text('Primary')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, left: 10),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isJHS,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isJHS = value!;
                                            });
                                            if (_isJHS) {
                                              _levelRunningShift!.add("JHS");
                                              print("FIRST $_levelRunningShift");
                                            } else {
                                              _levelRunningShift!.remove("JHS");
                                              print("FIRST $_levelRunningShift");
                                            }
                                          },
                                        ),
                                        const Text('JHS')
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller:comment_controllers[0][27],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Is your school one of two DIFFERENT schools making use of the same building? (Co-hosting)',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "Yes",
                                      groupValue: cohosting,
                                      onChanged: (value) {
                                        setState(() {
                                          cohosting = "Yes";
                                        });
                                        print(cohosting);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('YES')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "No",
                                      groupValue: cohosting,
                                      onChanged: (value) {
                                        setState(() {
                                          cohosting = "No";
                                        });
                                        print(cohosting);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('NO')
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                          bottom: 5,
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(right: 30, left: 20),
                          child: Container(
                            alignment: Alignment.topLeft,
                            child: Container(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextField(
                                  controller: comment_controllers[0][20],
                                  keyboardType: TextInputType.text,
                                  maxLines: null,
                                  textAlign: TextAlign.left,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: 'Comment',
                                      hintStyle: TextStyle(
                                          color: Color(0xffc8ccd0),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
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
                            margin: const EdgeInsets.only(right: 15),
                            child: Container(
                                alignment: Alignment.topLeft,
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 15,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'Is your school :',
                                    style: TextStyle(
                                      color: Color(0xff0a5b9a),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                )),
                          ),
                          Container(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      margin:
                                          const EdgeInsets.only(right: 5, left: 5),
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 5),
                                        child: Row(
                                          children: [
                                            Radio(
                                              value: "Boys Only",
                                              groupValue: _schoolIs,
                                              onChanged: (value) {
                                                setState(() {
                                                  _schoolIs = "Boys Only";
                                                });

                                                print(_schoolIs);
                                              },
                                              activeColor: const Color(0xff0a5b9a),
                                            ),
                                            const Text('Boys Only')
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin:
                                          const EdgeInsets.only(right: 5, left: 5),
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 5),
                                        child: Row(
                                          children: [
                                            Radio(
                                              value: "Girls Only",
                                              groupValue: _schoolIs,
                                              onChanged: (value) {
                                                setState(() {
                                                  _schoolIs = "Girls Only";
                                                });

                                                print(_schoolIs);
                                              },
                                              activeColor: const Color(0xff0a5b9a),
                                            ),
                                            const Text('Girls Only')
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 5, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 5),
                                    child: Row(
                                      children: [
                                        Radio(
                                          value: "Co-educational/mixed",
                                          groupValue: _schoolIs,
                                          onChanged: (value) {
                                            setState(() {
                                              _schoolIs = "Co-educational/mixed";
                                            });

                                            print(_schoolIs);
                                          },
                                          activeColor: const Color(0xff0a5b9a),
                                        ),
                                        const Text('Co-educational/mixed')
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller:comment_controllers[0][28],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Can a vehicle access your school?',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "Yes",
                                      groupValue: _vehicleAccess,
                                      onChanged: (value) {
                                        setState(() {
                                          _vehicleAccess = "Yes";
                                        });

                                        print(_vehicleAccess);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('YES')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "No",
                                      groupValue: _vehicleAccess,
                                      onChanged: (value) {
                                        setState(() {
                                          _vehicleAccess = "No";
                                        });

                                        print(_vehicleAccess);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('NO')
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                          bottom: 5,
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(right: 30, left: 20),
                          child: Container(
                            alignment: Alignment.topLeft,
                            child: Container(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextField(
                                  controller: comment_controllers[0][21],
                                  keyboardType: TextInputType.text,
                                  maxLines: null,
                                  textAlign: TextAlign.left,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: 'Comment',
                                      hintStyle: TextStyle(
                                          color: Color(0xffc8ccd0),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                if (_vehicleAccess == "Yes")
                  Container(
                    margin: const EdgeInsets.only(
                      bottom: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                              alignment: Alignment.topLeft,
                              child: const Padding(
                                padding: EdgeInsets.only(
                                  left: 10,
                                  right: 10,
                                  top: 15,
                                  bottom: 10,
                                ),
                                child: Text(
                                  'If YES, what is the road made of (Tick one box)',
                                  style: TextStyle(
                                    color: Color(0xff0a5b9a),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              )),
                        ),
                        Container(
                          child: Row(
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 10, left: 10),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 15),
                                  child: Row(
                                    children: [
                                      Radio(
                                        value: "Tar",
                                        groupValue: _vehicleAccessIfYes,
                                        onChanged: (value) {
                                          setState(() {
                                            _vehicleAccessIfYes = "Tar";
                                          });

                                          print(_vehicleAccessIfYes);
                                        },
                                        activeColor: const Color(0xff0a5b9a),
                                      ),
                                      const Text('Tar')
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 10, left: 10),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 15),
                                  child: Row(
                                    children: [
                                      Radio(
                                        value: "Earth",
                                        groupValue: _vehicleAccessIfYes,
                                        onChanged: (value) {
                                          setState(() {
                                            _vehicleAccessIfYes = "Earth";
                                          });

                                          print(_vehicleAccessIfYes);
                                        },
                                        activeColor: const Color(0xff0a5b9a),
                                      ),
                                      const Text('Earth')
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 10, left: 10),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 15),
                                  child: Row(
                                    children: [
                                      Radio(
                                        value: "Gravel",
                                        groupValue: _vehicleAccessIfYes,
                                        onChanged: (value) {
                                          setState(() {
                                            _vehicleAccessIfYes = "Gravel";
                                          });

                                          print(_vehicleAccessIfYes);
                                        },
                                        activeColor: const Color(0xff0a5b9a),
                                      ),
                                      const Text('Gravel')
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                            bottom: 5,
                          ),
                          child: Container(
                            margin: const EdgeInsets.only(right: 30, left: 20),
                            child: Container(
                              alignment: Alignment.topLeft,
                              child: Container(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 0),
                                  child: TextField(
                                    controller: comment_controllers[0][22],
                                    keyboardType: TextInputType.text,
                                    maxLines: null,
                                    textAlign: TextAlign.left,
                                    decoration: const InputDecoration(
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Color(0xff0a5b9a)),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Color(0xff0a5b9a)),
                                        ),
                                        border: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Color(0xff0a5b9a)),
                                        ),
                                        hintText: 'Comment',
                                        hintStyle: TextStyle(
                                            color: Color(0xffc8ccd0),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                // Container(
                //   margin: const EdgeInsets.only(
                //     bottom: 20,
                //   ),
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
                //                 'Which of these levels run shift system in your school?',
                //                 style: TextStyle(
                //                   color: Color(0xff0a5b9a),
                //                   fontSize: 16,
                //                   fontWeight: FontWeight.w300,
                //                 ),
                //               ),
                //             )),
                //       ),
                //       Container(
                //         child: Row(
                //           children: [
                //             Container(
                //               margin:
                //                   const EdgeInsets.only(right: 10, left: 10),
                //               child: Container(
                //                 margin: const EdgeInsets.only(right: 15),
                //                 child: Row(
                //                   children: [
                //                     Checkbox(
                //                       activeColor: const Color(0xff0a5b9a),
                //                       value: isChecked,
                //                       onChanged: (bool? value) {
                //                         setState(() {
                //                           isChecked = value!;
                //                         });
                //                       },
                //                     ),
                //                     const Text('Primary')
                //                   ],
                //                 ),
                //               ),
                //             ),
                //             Container(
                //               margin:
                //                   const EdgeInsets.only(right: 10, left: 10),
                //               child: Container(
                //                 margin: const EdgeInsets.only(right: 15),
                //                 child: Row(
                //                   children: [
                //                     Checkbox(
                //                       activeColor: const Color(0xff0a5b9a),
                //                       value: isChecked,
                //                       onChanged: (bool? value) {
                //                         setState(() {
                //                           isChecked = value!;
                //                         });
                //                       },
                //                     ),
                //                     const Text('JHS')
                //                   ],
                //                 ),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Does your school have a Hand washing facility?',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "Yes",
                                      groupValue: _handWashingFacility,
                                      onChanged: (value) {
                                        setState(() {
                                          _handWashingFacility = "Yes";
                                        });

                                        print(_handWashingFacility);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('YES')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "No",
                                      groupValue: _handWashingFacility,
                                      onChanged: (value) {
                                        setState(() {
                                          _handWashingFacility = "No";
                                        });

                                        print(_handWashingFacility);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('NO')
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                          bottom: 5,
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(right: 30, left: 20),
                          child: Container(
                            alignment: Alignment.topLeft,
                            child: Container(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextField(
                                  controller: comment_controllers[0][23],
                                  keyboardType: TextInputType.text,
                                  maxLines: null,
                                  textAlign: TextAlign.left,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: 'Comment',
                                      hintStyle: TextStyle(
                                          color: Color(0xffc8ccd0),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'How many individual toilet seats does your school own?',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      activeColor: const Color(0xff0a5b9a),
                                      value: _isBoysToilets,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          _isBoysToilets = value!;
                                        });
                                        if (_isBoysToilets) {
                                          _toilets!.add("Boys");
                                          print("FIRST $_toilets");
                                        } else {
                                          _toilets!.remove("Boys");
                                          print("FIRST $_toilets");
                                        }
                                      },
                                    ),
                                    const Text('Boys')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      activeColor: const Color(0xff0a5b9a),
                                      value: _isGirlsToilets,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          _isGirlsToilets = value!;
                                        });
                                        if (_isGirlsToilets) {
                                          _toilets!.add("Girls");
                                          print("FIRST $_toilets");
                                        } else {
                                          _toilets!.remove("Girls");
                                          print("FIRST $_toilets");
                                        }
                                      },
                                    ),
                                    const Text('Girls')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(right: 10, left: 5),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      activeColor: const Color(0xff0a5b9a),
                                      value: _isTeachersToilets,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          _isTeachersToilets = value!;
                                        });
                                        if (_isTeachersToilets) {
                                          _toilets!.add("Teacher");
                                          print("FIRST $_toilets");
                                        } else {
                                          _toilets!.remove("Teacher");
                                          print("FIRST $_toilets");
                                        }
                                      },
                                    ),
                                    const Text('Teachers')
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'How many urinals owned by school are available and functional',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      activeColor: const Color(0xff0a5b9a),
                                      value: _isBoysUrinals,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          _isBoysUrinals = value!;
                                        });
                                        if (_isBoysUrinals) {
                                          _urinals!.add("Boys");
                                          print("FIRST $_urinals");
                                        } else {
                                          _urinals!.remove("Boys");
                                          print("FIRST $_urinals");
                                        }
                                      },
                                    ),
                                    const Text('Boys')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      activeColor: const Color(0xff0a5b9a),
                                      value: _isGirlsUrinals,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          _isGirlsUrinals = value!;
                                        });
                                        if (_isGirlsUrinals) {
                                          _urinals!.add("Girls");
                                          print("FIRST $_urinals");
                                        } else {
                                          _urinals!.remove("Girls");
                                          print("FIRST $_urinals");
                                        }
                                      },
                                    ),
                                    const Text('Girls')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(right: 10, left: 5),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      activeColor: const Color(0xff0a5b9a),
                                      value: _isTeachersUrinals,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          _isTeachersUrinals = value!;
                                        });
                                        if (_isTeachersUrinals) {
                                          _urinals!.add("Teachers");
                                          print("FIRST $_urinals");
                                        } else {
                                          _urinals!.remove("Teachers");
                                          print("FIRST $_urinals");
                                        }
                                      },
                                    ),
                                    const Text('Teachers')
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                _buildSection("MATERIAL AND EQUIPMENTS"),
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
                            margin: const EdgeInsets.only(right: 15),
                            child: Container(
                                alignment: Alignment.topLeft,
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 15,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'How many of the following record books does your School have? Indicate the number:',
                                    style: TextStyle(
                                      color: Color(0xff0a5b9a),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                )),
                          ),
                          Container(
                            child: Column(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isAdmissionRegister,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isAdmissionRegister = value!;
                                            });
                                            if (_isAdmissionRegister) {
                                              _recordBooks!
                                                  .add("Admission Register");
                                              print("FIRST $_recordBooks");
                                            } else {
                                              _recordBooks!
                                                  .remove("Admission Register");
                                              print("FIRST $_recordBooks");
                                            }
                                          },
                                        ),
                                        const Text('Admission Register')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isInventory,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isInventory = value!;
                                            });
                                            if (_isInventory) {
                                              _recordBooks!.add("Inventory");
                                              print("FIRST $_recordBooks");
                                            } else {
                                              _recordBooks!.remove("Inventory");
                                              print("FIRST $_recordBooks");
                                            }
                                          },
                                        ),
                                        const Text('Inventory ')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isTeacherAttendance,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isTeacherAttendance = value!;
                                            });
                                            if (_isTeacherAttendance) {
                                              _recordBooks!
                                                  .add("Teacher Attendance");
                                              print("FIRST $_recordBooks");
                                            } else {
                                              _recordBooks!
                                                  .remove("Teacher Attendance");
                                              print("FIRST $_recordBooks");
                                            }
                                          },
                                        ),
                                        const Text('Teacher Attendance')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isClassRegister,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isClassRegister = value!;
                                            });
                                            if (_isClassRegister) {
                                              _recordBooks!.add("Class Register");
                                              print("FIRST $_recordBooks");
                                            } else {
                                              _recordBooks!
                                                  .remove("Class Register");
                                              print("FIRST $_recordBooks");
                                            }
                                          },
                                        ),
                                        const Text('Class Register')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isLogBook,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isLogBook = value!;
                                            });
                                            if (_isLogBook) {
                                              _recordBooks!.add("Logbook");
                                              print("FIRST $_recordBooks");
                                            } else {
                                              _recordBooks!.remove("Logbook");
                                              print("FIRST $_recordBooks");
                                            }
                                          },
                                        ),
                                        const Text('Logbook ')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isVisitorsBook,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isVisitorsBook = value!;
                                            });
                                            if (_isVisitorsBook) {
                                              _recordBooks!.add("Visitors Book");
                                              print("FIRST $_recordBooks");
                                            } else {
                                              _recordBooks!.remove("Visitors Book");
                                              print("FIRST $_recordBooks");
                                            }
                                          },
                                        ),
                                        const Text('Visitors Book ')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isFinancialRecordBook,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isFinancialRecordBook = value!;
                                            });
                                            if (_isFinancialRecordBook) {
                                              _recordBooks!
                                                  .add("Financial Record Book");
                                              print("FIRST $_recordBooks");
                                            } else {
                                              _recordBooks!
                                                  .remove("Financial Record Book");
                                              print("FIRST $_recordBooks");
                                            }
                                          },
                                        ),
                                        const Text('Financial Record Book')
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][29],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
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
                            margin: const EdgeInsets.only(right: 15),
                            child: Container(
                                alignment: Alignment.topLeft,
                                child: const Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 15,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'Does your school have the following functional equipment/materials? Indicate the number :',
                                    style: TextStyle(
                                      color: Color(0xff0a5b9a),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                )),
                          ),
                          Container(
                            child: Column(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isDesktopAdmin,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isDesktopAdmin = value!;
                                            });
                                            if (_isDesktopAdmin) {
                                              _equipments!
                                                  .add("Desktop Computers (Admin)");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove(
                                                  "Desktop Computers (Admin)");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Desktop Computers (Admin)')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isLaptopAdmin,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isLaptopAdmin = value!;
                                            });
                                            if (_isLaptopAdmin) {
                                              _equipments!.add("Laptop (Admin)");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove("Laptop (Admin)");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Laptop (Admin) ')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isLaptopTeachers,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isLaptopTeachers = value!;
                                            });
                                            if (_isLaptopTeachers) {
                                              _equipments!.add("Laptop (Admin)");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove("Laptop (Admin)");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Laptop (Teachers)')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isDesktopStudents,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isDesktopStudents = value!;
                                            });
                                            if (_isDesktopStudents) {
                                              _equipments!.add(
                                                  "Desktop Computers (Students)");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove(
                                                  "Desktop Computers (Students)");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Desktop Computers (Studies) ')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isLaptopStudents,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isLaptopStudents = value!;
                                            });
                                            if (_isLaptopStudents) {
                                              _equipments!.add("Laptop (Students)");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!
                                                  .remove("Laptop (Students)");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text(' Laptop (Studies)')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isLibraryBooks,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isLibraryBooks = value!;
                                            });
                                            if (_isLibraryBooks) {
                                              _equipments!.add("Library Books");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove("Library Books");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Library Books')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isPrinters,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isPrinters = value!;
                                            });
                                            if (_isPrinters) {
                                              _equipments!.add("Printers");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove("Printers");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Printers ')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isStaff,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isStaff = value!;
                                            });
                                            if (_isStaff) {
                                              _equipments!.add("Staff");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove("Staff");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Staff')
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10, left: 5),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          activeColor: const Color(0xff0a5b9a),
                                          value: _isMovementBook,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _isMovementBook = value!;
                                            });
                                            if (_isMovementBook) {
                                              _equipments!.add("Movement Book");
                                              print("FIRST $_equipments");
                                            } else {
                                              _equipments!.remove("Movement Book");
                                              print("FIRST $_equipments");
                                            }
                                          },
                                        ),
                                        const Text('Movement Book')
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      child: Container(
                        margin: const EdgeInsets.only(right: 30, left: 20),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextField(
                                controller: comment_controllers[0][30],
                                keyboardType: TextInputType.text,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: 'Comment',
                                    hintStyle: TextStyle(
                                        color: Color(0xffc8ccd0),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        child: Container(
                            alignment: Alignment.topLeft,
                            child: const Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 15,
                                bottom: 10,
                              ),
                              child: Text(
                                'Does the school have a playground',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "Yes",
                                      groupValue: _playground,
                                      onChanged: (value) {
                                        setState(() {
                                          _playground = "Yes";
                                        });

                                        print(_playground);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('YES')
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Radio(
                                      value: "No",
                                      groupValue: _playground,
                                      onChanged: (value) {
                                        setState(() {
                                          _playground = "No";
                                        });

                                        print(_playground);
                                      },
                                      activeColor: const Color(0xff0a5b9a),
                                    ),
                                    const Text('NO')
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                          bottom: 5,
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(right: 30, left: 20),
                          child: Container(
                            alignment: Alignment.topLeft,
                            child: Container(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextField(
                                  controller: comment_controllers[0][24],
                                  keyboardType: TextInputType.text,
                                  maxLines: null,
                                  textAlign: TextAlign.left,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: 'Comment',
                                      hintStyle: TextStyle(
                                          color: Color(0xffc8ccd0),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Container(
                //   margin: const EdgeInsets.only(bottom: 20),
                //   child: Row(
                //     children: [
                //       Expanded(
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           crossAxisAlignment: CrossAxisAlignment.center,
                //           children: [
                //             Container(
                //               margin:
                //                   const EdgeInsets.only(right: 10, left: 10),
                //               child: Container(
                //                 margin: const EdgeInsets.only(right: 15),
                //                 child: const Text('Grade'),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //       Expanded(
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           crossAxisAlignment: CrossAxisAlignment.center,
                //           children: [
                //             Container(
                //               margin: const EdgeInsets.only(left: 10),
                //               child: Container(
                //                 margin: const EdgeInsets.only(right: 15),
                //                 child: const Text('Stream'),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //       Expanded(
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           crossAxisAlignment: CrossAxisAlignment.center,
                //           children: [
                //             Container(
                //               margin: const EdgeInsets.only(right: 10, left: 5),
                //               child: Container(
                //                 margin: const EdgeInsets.only(right: 15),
                //                 child: const Text('Boys'),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //       Expanded(
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           crossAxisAlignment: CrossAxisAlignment.center,
                //           children: [
                //             Container(
                //               margin: const EdgeInsets.only(right: 10, left: 5),
                //               child: Container(
                //                 margin: const EdgeInsets.only(right: 15),
                //                 child: const Text('Girls'),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                // Container(
                //   margin:
                //       const EdgeInsets.only(bottom: 20, left: 15, right: 15),
                //   child: Row(
                //     crossAxisAlignment: CrossAxisAlignment.center,
                //     children: [
                //       Expanded(
                //         child: Container(
                //           margin: const EdgeInsets.only(right: 15),
                //           child: Container(
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(5),
                //               color: const Color(0xff0a5b9a),
                //             ),
                //             alignment: Alignment.center,
                //             child: const Padding(
                //               padding: EdgeInsets.only(
                //                 left: 10,
                //                 right: 10,
                //                 top: 15,
                //                 bottom: 15,
                //               ),
                //               child: Text(
                //                 'KG1',
                //                 style: TextStyle(
                //                   color: Color(0xffffffff),
                //                   fontStyle: FontStyle.italic,
                //                   fontSize: 14,
                //                   fontWeight: FontWeight.w300,
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ),
                //       ),
                //       Expanded(
                //         child: Container(
                //           margin: const EdgeInsets.only(right: 15),
                //           child: Container(
                //             alignment: Alignment.center,
                //             child: Container(
                //               height: 45,
                //               child: Padding(
                //                 padding: const EdgeInsets.only(left: 0),
                //                 child: TextFormField(
                //                   //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                //                   keyboardType: TextInputType.number,
                //
                //                   textAlign: TextAlign.center,
                //                   decoration: const InputDecoration(
                //                     enabledBorder: OutlineInputBorder(
                //                       borderSide:
                //                           BorderSide(color: Color(0xff0a5b9a)),
                //                     ),
                //                     focusedBorder: OutlineInputBorder(
                //                       borderSide:
                //                           BorderSide(color: Color(0xff0a5b9a)),
                //                     ),
                //                     border: OutlineInputBorder(
                //                       borderSide:
                //                           BorderSide(color: Color(0xff0a5b9a)),
                //                     ),
                //                     hintText: ' ',
                //                     hintStyle: TextStyle(
                //                       color: Color(0xff000000),
                //                       fontSize: 16,
                //                       fontWeight: FontWeight.w600,
                //                     ),
                //                   ),
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ),
                //       ),
                //       Expanded(
                //         child: Container(
                //           margin: const EdgeInsets.only(right: 15),
                //           child: Container(
                //             alignment: Alignment.center,
                //             child: Container(
                //               height: 45,
                //               child: Padding(
                //                 padding: const EdgeInsets.only(left: 0),
                //                 child: TextFormField(
                //                   validator: (value) {
                //                     if (value != null && value.isEmpty) {
                //                       return "required";
                //                     }
                //                   },
                //                   //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                //                   keyboardType: TextInputType.number,
                //
                //                   textAlign: TextAlign.center,
                //                   decoration: const InputDecoration(
                //                       enabledBorder: OutlineInputBorder(
                //                         borderSide: BorderSide(
                //                             color: Color(0xff0a5b9a)),
                //                       ),
                //                       focusedBorder: OutlineInputBorder(
                //                         borderSide: BorderSide(
                //                             color: Color(0xff0a5b9a)),
                //                       ),
                //                       border: OutlineInputBorder(
                //                         borderSide: BorderSide(
                //                             color: Color(0xff0a5b9a)),
                //                       ),
                //                       hintText: ' ',
                //                       hintStyle: TextStyle(
                //                           color: Color(0xff000000),
                //                           fontSize: 16,
                //                           fontWeight: FontWeight.w600)),
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ),
                //       ),
                //       Expanded(
                //         child: Container(
                //           margin: const EdgeInsets.only(right: 15),
                //           child: Container(
                //             alignment: Alignment.center,
                //             child: Container(
                //               height: 45,
                //               child: Padding(
                //                 padding: const EdgeInsets.only(left: 0),
                //                 child: TextFormField(
                //                   validator: (value) {
                //                     if (value != null && value.isEmpty) {
                //                       return "required";
                //                     }
                //                   },
                //
                //                   //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                //                   keyboardType: TextInputType.number,
                //                   textAlign: TextAlign.center,
                //                   decoration: const InputDecoration(
                //                       enabledBorder: OutlineInputBorder(
                //                         borderSide: BorderSide(
                //                             color: Color(0xff0a5b9a)),
                //                       ),
                //                       focusedBorder: OutlineInputBorder(
                //                         borderSide: BorderSide(
                //                             color: Color(0xff0a5b9a)),
                //                       ),
                //                       border: OutlineInputBorder(
                //                         borderSide: BorderSide(
                //                             color: Color(0xff0a5b9a)),
                //                       ),
                //                       hintText: ' ',
                //                       hintStyle: TextStyle(
                //                           color: Color(0xff000000),
                //                           fontSize: 16,
                //                           fontWeight: FontWeight.w600)),
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                _buildSection("SCHOOL INFO"),
                Container(
                  margin: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 15, left: 15),
                              child: Container(
                                margin: const EdgeInsets.only(right: 1),
                                child: const Text('Sum. Count'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(left: 10),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: const Text('Creche'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 10, left: 5),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: const Text('KG'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 10, left: 5),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: const Text('Pri'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 10, left: 5),
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: const Text('JHS'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin:
                      const EdgeInsets.only(bottom: 20, left: 15, right: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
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
                                'Pupils',
                                style: TextStyle(
                                  color: Color(0xffffffff),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[0][0],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: ' ',
                                    hintStyle: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },
                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[0][1],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },

                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[0][2],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },

                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[0][3],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin:
                      const EdgeInsets.only(bottom: 20, left: 15, right: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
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
                                'Teachers',
                                style: TextStyle(
                                  color: Color(0xffffffff),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[1][0],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: ' ',
                                    hintStyle: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },
                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[1][1],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },

                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[1][2],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },

                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[1][3],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin:
                      const EdgeInsets.only(bottom: 20, left: 15, right: 15),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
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
                                'Classrooms',
                                style: TextStyle(
                                  color: Color(0xffffffff),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[2][0],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff0a5b9a)),
                                    ),
                                    hintText: ' ',
                                    hintStyle: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },
                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[2][1],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },

                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[2][2],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },

                                  //converted from keyboardType: TextInputType.text to keyboardType: TextInputType.number,
                                  keyboardType: TextInputType.number,
                                  controller: controllers[2][3],
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ',
                                      hintStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(
                      top: 20, bottom: 20, left: 20, right: 20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      // backgroundColor:const Color(0xff00c66f),
                      minimumSize: Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        side: const BorderSide(color: Color(0xff00c66f)),
                      ),
                    ),
                    onPressed: submit,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(
                              top: 8, right: 8, bottom: 8, left: 130),
                          child: Text(
                            'Submit',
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
                          child: const Icon(
                            Icons.reply,
                            color: Color(0xffffffff),
                            size: 30.0,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
