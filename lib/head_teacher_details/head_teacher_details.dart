import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/user.dart';

import '../store.dart'; // import this

class HeadTeacherDetails extends StatefulWidget {
  const HeadTeacherDetails({Key? key}) : super(key: key);

  @override
  _HeadTeacherDetailsState createState() => _HeadTeacherDetailsState();
}

class _HeadTeacherDetailsState extends State<HeadTeacherDetails> {
  late School _school;
  late User _headTeacher;

  var loading = false;
  var formKey = GlobalKey<FormState>();

  List errorBag = [];

  @override
  void initState() {
    super.initState();
    init().whenComplete(() {
      setState(() {});
    });
  }

  init() async {
    var school = await Store.getSchool();
    var user = await Store.getUser();

    setState(() {
      _school = school;
      _headTeacher = user;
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
                'School Details',
                style: TextStyle(
                  color: Color(0xff000000),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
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
                  color: const Color(0xff0a5b9a),
                  child: Column(
                    children: [
                      Container(
                          alignment: Alignment.center,
                          child: Container(
                            height: 60,
                            width: 60,
                            margin: const EdgeInsets.only(top: 20),
                            color: const Color(0xffffffff),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Image.asset('assets/images/school43.png'),
                            ),
                          )),
                      Container(
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.only(bottom: 30, top: 10),
                            child: Text(
                              'School Details',
                              style: TextStyle(
                                color: Color(0xffffffff),
                                fontSize: 18,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          )),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(
                    top: 30,
                    left: 15,
                    right: 5,
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(
                          bottom: 30,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        child: const Padding(
                                      padding: EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Name of Head Teacher',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )),
                                    Container(
                                        child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        _headTeacher.fullName,
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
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
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        child: const Padding(
                                      padding: EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Phone',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )),
                                    Container(
                                        child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        _headTeacher.phoneNumber != null ? _headTeacher.phoneNumber : "N/A" ,
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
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
                        margin: const EdgeInsets.only(
                          bottom: 30,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        child: const Padding(
                                      padding: EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'EMIS Code',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )),
                                    Container(
                                        child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        _school.ges_code != null ? _school.ges_code : "N/A",
                                        style: const TextStyle(
                                          color: const Color(0xff000000),
                                          fontSize: 14,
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
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        child: const Padding(
                                      padding: EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'School',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )),
                                    Container(
                                        child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        _school.name,
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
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
                        margin: const EdgeInsets.only(
                          bottom: 30,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        child: const Padding(
                                      padding: EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Head Teacher Email',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )),
                                    Container(
                                        child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        _headTeacher.email != null ? _headTeacher.email : "N/A",
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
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
                        margin: const EdgeInsets.only(
                          bottom: 30,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        child: const Padding(
                                      padding: EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'School Description',
                                        style: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )),
                                    Container(
                                        child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                      ),
                                      child: Text(
                                        _school.description,
                                        style: const TextStyle(
                                          color: const Color(0xff000000),
                                          fontSize: 14,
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
                    ],
                  ),
                ),
              ],
            ))));
  }
}
