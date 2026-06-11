import 'dart:convert';
import "dart:math" as math;

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/teacher.dart';
import 'package:msrc/teacher_details/teacher_details.dart';
import 'package:msrc/teacher_registration/teacher_registration.dart';

import '../c.dart';
import '../store.dart';

class TeacherList extends StatefulWidget {
  const TeacherList({Key? key}) : super(key: key);

  @override
  _TeacherListState createState() => _TeacherListState();
}

class _TeacherListState extends State<TeacherList> {
  var loading = false;
  List<Teacher> _teachers = [];

  List errorBag = [];

  var staffId = TextEditingController();

  int? teacherId;

  @override
  void initState() {
    fetchTeacher();
    super.initState();
  }

  fetchTeacher() async {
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
      var res = await dio.get("$BASE_URL/school/teachers/${user.scopeId}",
          options: options);

      if (res.data['success']) {
        print(res.data['data']);

        Store.setTeachers(res.data['data']);

        _teachers = Teacher.decode(jsonEncode(res.data['data']));

        if (_teachers.isEmpty) {
         if(mounted) await alertDialog(context, 'No teacher found', status: 'Succeess');

          setState(() {
            loading = false;
          });
        }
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

        print(e.response);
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

  void _moveToRegisterScreen() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const TeacherRegistration()),
    );
  }

  List<Widget> _buildTeacher() {
    return _teachers.map((teacher) {
      return Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TeacherDetails(teacher)),
              ).then((value) => {
                    fetchTeacher(),
                  });
            },
            child: Container(
              margin: const EdgeInsets.only(top: 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(0),
                color: const Color(0xffffffff),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 0, right: 4),
                      child: Container(
                        height: 50,
                        width: 50,
                        margin: const EdgeInsets.only(
                            bottom: 0, right: 10, left: 10),
                        child: Image.asset(teacher.avatar != null
                            ? teacher.avatar ?? ""
                            : 'assets/images/img_3.png'),
                      ),
                    ),
                    Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            child: Text(
                              '${teacher.first_name} ${teacher.last_name}'
                                  .toUpperCase(),
                              style: const TextStyle(
                                color: Color(0xff000000),
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 3),
                                child: Row(
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        'Status:',
                                        style: TextStyle(
                                          color: Color(0xff9f9b9b),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        " ${teacher.status?.toUpperCase()} | " ??
                                            "",
                                        style: const TextStyle(
                                          color: Color(0xff9f9b9b),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Container(
                              //   margin: const EdgeInsets.only(top: 3),
                              //   child: Row(
                              //     children: [
                              //       const Padding(
                              //         padding: EdgeInsets.only(
                              //           left: 0,
                              //         ),
                              //         child: Text(
                              //           'Gender: ',
                              //           style: TextStyle(
                              //             color: Color(0xff9f9b9b),
                              //             fontSize: 12,
                              //             fontWeight: FontWeight.w400,
                              //           ),
                              //         ),
                              //       ),
                              //       Padding(
                              //         padding: const EdgeInsets.only(
                              //           left: 0,
                              //         ),
                              //         child: Text(
                              //           '${teacher.gender}  | ',
                              //           style: const TextStyle(
                              //             color: Color(0xff9f9b9b),
                              //             fontSize: 12,
                              //             fontWeight: FontWeight.w400,
                              //           ),
                              //         ),
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              Container(
                                margin: const EdgeInsets.only(top: 3),
                                child: Row(
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        'Staff ID: ',
                                        style: TextStyle(
                                          color: Color(0xff9f9b9b),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        teacher.staff_number == null
                                            ? ''
                                            : teacher.staff_number ?? "",
                                        style: const TextStyle(
                                          color: Color(0xff9f9b9b),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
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
      );
    }).toList();
  }

  previewReleasedTeacherDialog(
      BuildContext context, List<Map<String, String>> info) {
    Widget cancelButton = TextButton(
      child: const Text(
        "Cancel",
        style: TextStyle(
          color: Colors.red,
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
      ),
      onPressed: () {
        Navigator.pop(context, false);
      },
    );
    Widget ConfirmButton = TextButton(
      child: const Text(
        "Add Teacher",
        style: TextStyle(
          color: Color(0xff00c66f),
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
      ),
      onPressed: () {
        // Navigator.pop(context, true);
        _addTeacher();
      },
    );

    List<Widget> _buildPreview(context, List<Map<String, String>> info) {
      List<Widget> widgets = [];

      info.forEach((element) {
        element.forEach((key, value) => {
              if (value.length > 0)
                {
                  widgets.add(Row(children: [
                    Text("$key : "),
                    Expanded(
                        child: Text(
                      " $value",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    )),
                  ]))
                }
            });
      });

      return widgets;
    }

    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('TEACHER DETAILS'),
            content: SingleChildScrollView(
              child: Column(children: [..._buildPreview(context, info)]),
            ),
            actions: <Widget>[cancelButton, ConfirmButton],
          );
        });
  }

  void _searchTeacher() async {
    print("STAFF ID ${staffId.text}");

    List<Map<String, String>> preview = [];

    preview.add({"Staff ID": staffId.text});

    setState(() {
      loading = true;
    });

    var token = await Store.getToken();

    showLoaderDialog(context);

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();

    print("TOKEN ---- $token");
    try {
      var res = await dio.get(
          "$BASE_URL/search/released-teachers/${staffId.text}",
          options: options);

      print("RESPONSE DATA ---- ${res.data}");

      Navigator.of(context).pop();
      if (res.data['success']) {
        if (res.data["data"].isEmpty) {
          await alertDialog(
              context, 'No Teacher With The Given Staff ID Found');
        }

        preview.add({
          "First Name": res.data['data'][0]['first_name'],
          "Last Name": res.data['data'][0]['last_name'],
          "Gender": res.data['data'][0]['gender'],
          "Rank": res.data['data'][0]['rank'],
          "Qualification": res.data['data'][0]['qualification'],
          "Academic Qualification": res.data['data'][0]
              ['academic_qualification'],
          "Professional Qualification": res.data['data'][0]
              ['professional_qualification'],
        });

        teacherId = res.data["data"][0]["id"];

        print("Teacher ID ----- $teacherId");

        await previewReleasedTeacherDialog(context, preview);

        print(res);
        print("SUCCESS");
        setState(() {
          loading = false;
        });
      }
    } catch (e) {
      print("ERROR");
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

    staffId.text = "";
  }

  void _addTeacher() async {
    // /add-teacher

    setState(() {
      loading = true;
    });

    var token = await Store.getToken();

    showLoaderDialog(context);

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();

    var body = {"teacher_id": teacherId};
    print("TOKEN ---- $token");
    print("TEACHER ID---- $teacherId");

    try {
      var res =
          await dio.post("$BASE_URL/add-teacher", data: body, options: options);

      Navigator.of(context).pop();
      if (res.data['success']) {
        await alertDialog(context, 'Teacher Added Successfully');
        print("SUCCESS");
        fetchTeacher();
        print("DATA");
        Navigator.of(context).pop();
      }
    } catch (e) {
      Navigator.pop(context);
      print("Hello");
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
        print("ERROR BAG ${errorBag}");
        alertDialog(context, e.response.toString().substring(66, 101),
            status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

  void _showModal(BuildContext context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.only(top: 30),
              child: Column(mainAxisSize: MainAxisSize.max, children: <Widget>[
                Container(
                  margin: const EdgeInsets.only(top: 15, right: 15, left: 5),
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: Container(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: TextField(
                            keyboardType: TextInputType.text,
                            controller: staffId,
                            maxLines: null,
                            textAlign: TextAlign.left,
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
                                hintText: 'Enter Teacher Staff ID Here',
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
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(
                        top: 15, bottom: 20, left: 10, right: 10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // backgroundColor: const Color(0xff00c66f),
                        minimumSize: Size(double.infinity, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          side: const BorderSide(color: Color(0xff00c66f)),
                        ),
                      ),
                      onPressed: _searchTeacher,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(
                                top: 8, right: 8, bottom: 8, left: 70),
                            child: Text(
                              'Search For Teacher',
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
                              Icons.search,
                              color: Color(0xffffffff),
                              size: 30.0,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
      ),
      home: Scaffold(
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
            'Teachers List',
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
                } else if (result == 1) {
                  _showModal(context);
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //       builder: (context) => TeacherRegistration()),
                  // );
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
                const PopupMenuDivider(),
                const PopupMenuItem(
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.0, right: 25),
                    child: Text(
                      'Search For Teacher',
                      style: TextStyle(
                          color: Color(0xff3e3956),
                          fontSize: 20,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                  value: 1,
                ),
              ],
            ),
          ],
        ),
        body: _teachers.length > 0
            ? SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    Container(
                      child: Column(
                        children: [..._buildTeacher()],
                      ),
                    ),
                  ],
                ),
              )
            : loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : Container(
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          "No Teacher Found",
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                        const Text(
                          "Register a teacher by clicking on the button below",
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, bottom: 20, left: 20, right: 20),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              // backgroundColor: const Color(0xff00c66f),
                              minimumSize: Size(double.infinity, 52),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                side:
                                    const BorderSide(color: Color(0xff00c66f)),
                              ),
                            ),
                            onPressed: _moveToRegisterScreen,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(
                                      top: 8, right: 8, bottom: 8, left: 70),
                                  child: Text(
                                    'Register A Teacher',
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
    );
  }
}
