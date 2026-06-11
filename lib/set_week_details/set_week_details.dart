import 'dart:math' as math;

import "package:flutter/material.dart";
import 'package:msrc/models/school_class.dart';
import 'package:msrc/student_enrollment/student_enrollment.dart';

import '../c.dart';
import '../store.dart'; // import this

class SetWeekDetails extends StatefulWidget {
  const SetWeekDetails({Key? key}) : super(key: key);

  @override
  _SetWeekDetailsState createState() => _SetWeekDetailsState();
}

class _SetWeekDetailsState extends State<SetWeekDetails> {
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
  String? _currentYears;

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
    '20',
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
    '28',
    '29',
    '30',
    '31'
  ];

  final _levels = ["KG", "PRIMARY", "JHS"];
  String? _currentLevels;

  final terms = ['0','1', '2', '3'];
  String? _currentTerms;
  String? _currentTermWeeks;

  final semesters = ['0','1', '2'];
  String? _currentSemester;
  String? _currentSemesterWeeks;

  final days = ['1', '2', '3', '4', '5'];
  String? _currentDays;

  final semesterSessionDays = ['0', '1', '2', '3', '4', '5'];
  String? _currentSemesterSessionDays;

  final termlySessionDays = ['0', '1', '2', '3', '4', '5'];
  String? _currentTermlySessionDays;

  List<SchoolClass> _classes = [];

  @override
  void initState() {
    getWeekDetail();

    super.initState();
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
            'SRC Weekly',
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
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[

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
                                'Level',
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
                              value: _currentLevels,
                              items: _levels.map((year) {
                                return DropdownMenuItem(
                                  value: year,
                                  child: Text(
                                    year,
                                    style: const TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) =>
                                  setState(() => _currentLevels = val),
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
                                    year,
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
              ...getSemesterWidget(),
              getSemesterSessionDaysWidget(),
              ...getTermWidget(),
              getTermlySessionDaysWidget(),
              Container(
                margin: const EdgeInsets.only(
                  left: 5,
                  right: 5,
                ),
                child: Column(
                  children: const [
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Container(
                    //         child: Padding(
                    //       padding: const EdgeInsets.all(8.0),
                    //       child: Text(
                    //         'School Session Days',
                    //         style: TextStyle(
                    //           color: Color(0xff000000),
                    //           fontSize: 18,
                    //           fontWeight: FontWeight.w400,
                    //         ),
                    //       ),
                    //     )),
                    //     Container(
                    //       width: 150,
                    //       child: Padding(
                    //         padding: const EdgeInsets.all(8.0),
                    //         child: DropdownButtonFormField<String>(
                    //           value: _currentDays,
                    //           hint: Text('Select'),
                    //           items: days.map((day) {
                    //             return DropdownMenuItem(
                    //               value: day,
                    //               child: Text(
                    //                 '$day',
                    //                 style: TextStyle(
                    //                   color: Color(0xff000000),
                    //                   fontSize: 18,
                    //                   fontWeight: FontWeight.w400,
                    //                 ),
                    //               ),
                    //             );
                    //           }).toList(),
                    //           onChanged: (val) =>
                    //               setState(() => _currentDays = val),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // )
                  ],
                ),
              ),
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
                  onPressed: setWeekDetail,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(
                            top: 8, right: 8, bottom: 8, left: 70),
                        child: Text(
                          'Set Week Details',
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
                          color: const Color(0xffffffff),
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
    );
  }

  List<Widget> getSemesterWidget() {
    var grade3 = _classes.any((element) => element.grade_id >= 3);
    if (!grade3) return [const SizedBox.shrink()];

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
                            term,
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
                            week,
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

  Widget getSemesterSessionDaysWidget() {
    var grade3 = _classes.any((element) => element.grade_id >= 3);

    if (!grade3) return const SizedBox.shrink();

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
                  'School Session Days(S)',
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
                    value: _currentSemesterSessionDays,
                    items: semesterSessionDays.map((term) {
                      return DropdownMenuItem(
                        value: term,
                        child: Text(
                          term,
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() => _currentSemesterSessionDays = val);
                      print("$_currentSemesterSessionDays SEM DAYS");

                    }
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  List<Widget> getTermWidget() {
    // var grade3 = _classes.any((element) => element.grade_id < 3);
    // if(!grade3) return [SizedBox.shrink()];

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
                      hint: const Text('Select'),
                      value: _currentTerms,
                      items: terms.map((term) {
                        return DropdownMenuItem(
                          value: term,
                          child: Text(
                            term,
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
                    'Terms Week Number',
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
                      value: _currentTermWeeks,
                      items: weeks.map((week) {
                        return DropdownMenuItem(
                          value: week,
                          child: Text(
                            week,
                            style: const TextStyle(
                              color: Color(0xff000000),
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) =>
                          setState(() => _currentTermWeeks = val),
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

  Widget getTermlySessionDaysWidget() {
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
                  'School Session Days(T)',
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
                    value: _currentTermlySessionDays,
                    hint: const Text('Select'),
                    items: termlySessionDays.map((term) {
                      return DropdownMenuItem(
                        value: term,
                        child: Text(
                          term,
                          style: const TextStyle(
                            color: Color(0xff000000),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val)
                    {
                            setState(() => _currentTermlySessionDays = val);
                            print("$_currentTermlySessionDays TERM DAYS");
                          }),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  void setWeekDetail() async {
    Store.setCurrentWeekDetail(
        _currentSemesterSessionDays,
        _currentTermWeeks,
        _currentSemesterWeeks,
        _currentTerms,
        _currentSemester,
        _currentYears,
        _currentSemesterSessionDays,
        _currentTermlySessionDays,
      _currentLevels,
    );
    await alertDialog(context, 'Week detail set successfully');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StudentEnrollment()),
    );
  }

  getWeekDetail() async {
    var weekDetail = await Store.getCurrentWeekDetail();
    var classes = await Store.getSchoolClasses();

    setState(() {
      _currentLevels= weekDetail['level'];
      _currentDays = weekDetail['day'];
      _currentTermWeeks = weekDetail['term_week'];
      _currentSemesterWeeks = weekDetail['sem_week'];
      _currentTerms = weekDetail['term'];
      _currentSemester = weekDetail['sem'];
      _currentYears = weekDetail['year'];
      _currentSemesterSessionDays = weekDetail['sem_days'];
      _currentTermlySessionDays = weekDetail['term_days'];
      _classes = classes;
    });
  }
}
