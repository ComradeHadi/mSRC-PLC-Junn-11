import 'dart:io' show Platform;

import "package:flutter/material.dart";
import 'package:msrc/head_teacher_details/head_teacher_details.dart';
import 'package:msrc/itineraries/fetch_submitted_itinerary.dart';
import 'package:msrc/login/login.dart';
import 'package:msrc/pregnancy_tracker/girls_pregnancy.dart';
import 'package:msrc/report/report.dart';
import 'package:msrc/submit_image/submit_image.dart';
import 'package:msrc/summary/summary_analytics.dart';
import 'package:msrc/user_profile/user_profile.dart';
import 'package:msrc/wash/wash.dart';
import 'package:msrc/plc/plc_dashboard.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../c.dart';
import '../pregnancy_tracker/pregnancy_tracker_sections_screen.dart';

class Menu extends StatefulWidget {
  const Menu({Key? key}) : super(key: key);

  @override
  _MenuState createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,theme: ThemeData(
    useMaterial3: false,),      home: Scaffold(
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
            'Main Menu',
            style: TextStyle(
                color: Color(0xff3e3956),
                fontSize: 20,
                fontWeight: FontWeight.w400),
          ),
          actions: <Widget>[
            PopupMenuButton(
              icon: const Icon(
                Icons.more_vert_outlined,
                color: Color(0xffC6C6C6),
                size: 30.0,
              ),
              offset: Offset(0, kToolbarHeight),
              onSelected: (result) async {
                //clear access token and redirect user to login page
                if (result == 0) {
                  var pref = await SharedPreferences.getInstance();

                  List<Map<String, String>> _info = [
                    {"": "ARE YOU SURE YOU WANT TO LOGOUT?"}
                  ];

                  var result = await confirmLogoutDialog(context, _info);

                  //4
                  if (!result) {
                    return;
                  }

                  pref.remove(ACCESS_TOKEN);
                  Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => Login()));
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                const PopupMenuItem(
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.0, right: 25),
                    child: Text(
                      'Logout',
                      style: TextStyle(
                          color: Color(0xff3e3956),
                          fontSize: 20,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                  value: 0,
                ),
                const PopupMenuDivider(),
                const PopupMenuItem(
                    child: Padding(
                  padding: EdgeInsets.only(left: 8.0, right: 25),
                  child: Text(
                    'Options',
                    style: TextStyle(
                        color: Color(0xff3e3956),
                        fontSize: 20,
                        fontWeight: FontWeight.w400),
                  ),
                )),
              ],
            ),
          ],
        ),
        body: Center(
          child: Container(
            constraints: const BoxConstraints.expand(),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/images/bg_with_image.jpg'),
                    fit: BoxFit.cover)),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 30, bottom: 10, left: 8, right: 8),
                      child: Column(
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(bottom: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5.0),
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
                                        bottom: 0, right: 10, left: 10),
                                    child: Image.asset(
                                        'assets/images/sch_registration_menu_image.png'),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const HeadTeacherDetails()),
                                    );
                                  },
                                  child: Container(
                                      child: const Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Text(
                                      'School Details',
                                      style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  )),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Report()),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                color: const Color(0xffffffff),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 50,
                                      width: 50,
                                      margin: const EdgeInsets.only(
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/main_src.png'),
                                    ),
                                  ),
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Text(
                                      'School Report Card',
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
                                    builder: (context) => UserProfile()),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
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
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/user_settings.png'),
                                    ),
                                  ),
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Text(
                                      'User Profile',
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
                          // GestureDetector(
                          //   onTap: () {
                          //     Navigator.push(
                          //       context,
                          //       MaterialPageRoute(builder: (context) => ReportError()),
                          //     );
                          //   },
                          //   child:Container(
                          //     margin: EdgeInsets.only(bottom:10),
                          //     decoration: BoxDecoration(
                          //       borderRadius: BorderRadius.circular(5.0),
                          //       color: Color(0xffffffff),
                          //     ),
                          //     child: Row(
                          //       children: [
                          //         Padding(
                          //           padding: const EdgeInsets.all(8.0),
                          //           child: Container(
                          //             height: 50,
                          //             width: 50,
                          //             margin: EdgeInsets.only(bottom: 0,right: 10,left: 10),
                          //             child: Image.asset('assets/images/error_reporting.png'),
                          //
                          //           ),
                          //         ),
                          //         Container(
                          //             child: const Padding(
                          //               padding: EdgeInsets.all(1),
                          //               child: Text('Report Error',style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.w400,),),
                          //
                          //             )
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          //
                          // ),
                          // GestureDetector(
                          //   onTap: () {
                          //     Navigator.push(
                          //       context,
                          //       MaterialPageRoute(builder: (context) => HeadTeacherDetails()),
                          //     );
                          //   },
                          //   child:Container(
                          //     margin: EdgeInsets.only(bottom:10),
                          //     decoration: BoxDecoration(
                          //       borderRadius: BorderRadius.circular(5.0),
                          //       color: Color(0xffffffff),
                          //     ),
                          //     child: Row(
                          //       children: [
                          //         Padding(
                          //           padding: const EdgeInsets.all(8.0),
                          //           child: Container(
                          //             height: 50,
                          //             width: 50,
                          //             margin: EdgeInsets.only(bottom: 0,right: 10,left: 10),
                          //             child: Image.asset('assets/images/user_settings.png'),
                          //
                          //           ),
                          //         ),
                          //         Container(
                          //             child: const Padding(
                          //               padding: EdgeInsets.all(1),
                          //               child: Text('User Profile',style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.w400,),),
                          //
                          //             )
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),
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
                          //           child: Image.asset('assets/images/error_reporting.png'),
                          //
                          //         ),
                          //       ),
                          //       Container(
                          //           child: const Padding(
                          //             padding: EdgeInsets.all(1),
                          //             child: Text('Report Error',style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.w400,),),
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
                                    builder: (context) => SummaryAnalytics()),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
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
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/summary_analyics.png'),
                                    ),
                                  ),
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Text(
                                      'Summary Analytics',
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

                          // Platform.isWindows ? Container() :
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SubmitImage()),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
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
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/image.png'),
                                    ),
                                  ),
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Text(
                                      'Submit An Image',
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
                                MaterialPageRoute(builder: (context) => Wash()),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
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
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/indicator-ig.jpeg'),
                                    ),
                                  ),
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Text(
                                      'WASH',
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

                          //
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const PlcDashboard()),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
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
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/indicator-ig.jpeg'),
                                    ),
                                  ),
                                  Container(
                                      child: const Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Text(
                                      'PLC',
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

                          //
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const PregnancyTrackerSectionsScreen()),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                color: const Color(0xffffffff),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 50,
                                      width: 50,
                                      margin: const EdgeInsets.only(
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/pregnancy_tracker.png'),
                                    ),
                                  ),
                                  Container(
                                    child: const Padding(
                                      padding: EdgeInsets.all(1),
                                      child: Text(
                                        'Girls Pregnancy',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          //
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const PregnancyTrackerSectionsScreen()),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                color: const Color(0xffffffff),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 50,
                                      width: 50,
                                      margin: const EdgeInsets.only(
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/tvet.png'),
                                    ),
                                  ),
                                  Container(
                                    child: const Padding(
                                      padding: EdgeInsets.all(1),
                                      child: Text(
                                        'TVET Education',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          //
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const FetchSubmittedItineraries()),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                color: const Color(0xffffffff),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 50,
                                      width: 50,
                                      margin: const EdgeInsets.only(
                                          bottom: 0, right: 10, left: 10),
                                      child: Image.asset(
                                          'assets/images/itinerary.png'),
                                    ),
                                  ),
                                  Container(
                                    child: const Padding(
                                      padding: EdgeInsets.all(1),
                                      child: Text(
                                        'Additional information',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400,
                                        ),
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
                  ),
                  const SizedBox(height: 50),
                  Platform.isWindows
                      ? const Text(
                          "v 13.0.0",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      : const Text(
                          // "v ${_packageInfo.version}",
                          "v 13.0.0",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
