import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/set_term_details/set_term_details.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../c.dart';
import '../store.dart'; // import this

enum options { NO, YES, NULL }

class GeneralIssues extends StatefulWidget {
  const GeneralIssues({Key? key}) : super(key: key);

  @override
  _GeneralIssuesState createState() => _GeneralIssuesState();
}

class _GeneralIssuesState extends State<GeneralIssues> {
  //Under healthy add question: Does the school observe the COVID-19 Protocols? ------------------DONE

  final choice = [1.toString(), 2.toString(), 3.toString()];
  String? _currentOption;
  static const NO = 'NO';
  static const YES = 'YES';
  static const Null = "Null";
  String _current_term = '';
  String _current_semester = '';
  String _current_year = '';
  String _currentSemesterSessionDays = '';

  String _school_name = '';
  final List<String> _questions = [
    'Do community members volunteer to be involved in teaching at school?',
    'Do SMCs and  PTA executives discuss and prepare the SPIP',
    'Do most parents attend PTA meetings?',
    'Do parents or community members actively participate in school activities (e.g. drama, sports, music,open day speach day, and constitution work)',
    'Do teachers use different teaching methods, for example plenary lessons and dividing the class into small groups to work?',
    'Do children learn about HIV/AIDS in school',
    'Are children who are pregnant allowed to attend school?',
    'Are girls who have had a baby allowed to come back to school after delivery',
    'Do girls and boys know who to report to in case of bullying or sexual harassment?',
    'Do children and teachers wash their hands with soap',
    'Is the school compound clean?',
    'Does the school observe the COVID-19 protocols?',
    'Does the school have and enforce policies prohibiting corporal punishment (for eg. caning)?',
    'Does the school promote positive disciplinary procedures?',
    'Is the school compound safe for children to play? (eg no busy roads,cattle grassing, river nearby etc)',
  ];

  List<int?> _answers = [];

  var loading = false;
  var formKey = GlobalKey<FormState>();

  List errorBag = [];

  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    _answers = List<int?>.generate(_questions.length, (i) => -1);

    var school = await Store.getSchool();
    var termDetail = await Store.getCurrentTermDetail();

    if (termDetail['year'] == null) {
      await alertDialog(context, 'Please set termly details');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SetTermDetails()),
      );
    }
    setState(() {
      _school_name = school.name;
      _current_term = termDetail['term']!;
      _current_semester = termDetail['sem']!;
      _current_year = termDetail['year']!;
      _currentSemesterSessionDays = termDetail['sem_days']!;
    });
  }

  submit() async {
    errorBag.clear();
    //
    //   if ( !formKey.currentState!.validate()) {
    //     return;
    //   }

    // if(){
    //   await alertDialog(context, "All input fields are required");
    //   return;
    // }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var general_issues_data_object = [];
    for (int i = 0; i < _questions.length; i++) {
      general_issues_data_object.add({
        "measure_item": _questions[i],
        "status": _answers[i] == 1
            ? YES
            : _answers[i] == 2
                ? NO
                : _answers[i] == 3
                    ? Null
                    : Null
      });
    }

    var body = {
      "term": _current_term,
      "semester": _current_semester,
      "year": _current_year,
      "semester_week_number": _currentSemesterSessionDays,
      "general_issues_data_object": general_issues_data_object
    };

    print("DATA GENERAL ISSUES ---------- $general_issues_data_object");



    if (general_issues_data_object.isEmpty) {
      return;
    }

    var dio = Store.dioRun();
    try {
      var res = await dio.post("$BASE_URL/general/issue",
          data: body, options: options);
      Navigator.pop(context);

      if (res.data['success']) {
        await alertDialog(context, 'General issue created successfully');

        Navigator.pop(context);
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
            'GENERAL ISSUES',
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
          child: Column(
            children: <Widget>[
              Container(
                color: const Color(0xff0a5b9a),
                child: Container(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                        top: 15,
                        bottom: 15,
                      ),
                      child: Text(
                        _school_name,
                        style: const TextStyle(
                          color: const Color(0xffffffff),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    )),
              ),
              Container(
                margin: const EdgeInsets.only(
                  top: 30,
                  left: 0,
                  right: 0,
                ),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        bottom: 0,
                      ),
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
                                      child: Padding(
                                    padding: const EdgeInsets.only(bottom: 30),
                                    child: Text(
                                      'Term $_current_term',
                                      style: const TextStyle(
                                        color: const Color(0xff000000),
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
                                      child: Padding(
                                    padding: const EdgeInsets.only(bottom: 30),
                                    child: Text(
                                      'Semester $_current_semester',
                                      style: const TextStyle(
                                        color: const Color(0xff000000),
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
                                      child: Padding(
                                    padding: const EdgeInsets.only(bottom: 30),
                                    child: Text(
                                      _current_year,
                                      style: const TextStyle(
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
                  ],
                ),
              ),
              Container(
                child: Column(
                  children: [
                    Container(
                      color: const Color(0xffefefef),
                      child: Container(
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 15,
                              bottom: 15,
                            ),
                            child: Text(
                              'COMMUNITY INVOLVEMENT',
                              style: TextStyle(
                                color: Color(0xff0a5b9a),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          )),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                            flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[0],
                                            style: const TextStyle(
                                              color: const Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[0] = 1;
                                              }else if(val == "NO"){
                                                _answers[0] = 2;
                                              }else if (val == "NULL"){
                                                _answers[0] = 3;
                                              }
                                              print(_answers[8]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin: const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[1],
                                            style: const TextStyle(
                                              color: const Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[1] = 1;
                                              }else if(val == "NO"){
                                                _answers[1] = 2;
                                              }else if (val == "NULL"){
                                                _answers[1] = 3;
                                              }
                                              print(_answers[1]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin: const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[2],
                                            style: const TextStyle(
                                              color: Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[2] = 1;
                                              }else if(val == "NO"){
                                                _answers[2] = 2;
                                              }else if (val == "NULL"){
                                                _answers[2] = 3;
                                              }
                                              print(_answers[2]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Container(
                              margin: const EdgeInsets.only(right: 30, left: 10),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[3],
                                            style: const TextStyle(
                                              color: Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        right: 30, left: 15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child: Container(
                                        height: 45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            top: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            right: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            left: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString()
                                                    ? "YES"
                                                    : option == 2.toString()
                                                    ? "NO"
                                                    : "NULL",
                                                child: Text(
                                                  option == 1.toString()
                                                      ? "YES"
                                                      : option == 2.toString()
                                                      ? "NO"
                                                      : "NULL",
                                                  style: TextStyle(
                                                    color: Color(0xff000000),
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                            onChanged: (val) {
                                              setState(() {
                                                if (val == "YES") {
                                                  _answers[3] = 1;
                                                } else if (val == "NO") {
                                                  _answers[3] = 2;
                                                } else if (val == "NULL") {
                                                  _answers[3] = 3;
                                                }
                                                print(_answers[3]);
                                                // print(int.tryParse(val));
                                                // print(int.parse(val));
                                                print((val));
                                              });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin: const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                  ],
                ),
              ),
              Container(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        top: 10,
                      ),
                      color: const Color(0xffefefef),
                      child: Container(
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 15,
                              bottom: 15,
                            ),
                            child: Text(
                              'EFFECTIVE TEACHING AND LEARNING',
                              style: TextStyle(
                                color: Color(0xff0a5b9a),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          )),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[4],
                                            style: const TextStyle(
                                              color: Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[4] = 1;
                                              }else if(val == "NO"){
                                                _answers[4] = 2;
                                              }else if (val == "NULL"){
                                                _answers[4] = 3;
                                              }
                                              print(_answers[4]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin: const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[5],
                                            style: const TextStyle(
                                              color: const Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[5] = 1;
                                              }else if(val == "NO"){
                                                _answers[5] = 2;
                                              }else if (val == "NULL"){
                                                _answers[5] = 3;
                                              }
                                              print(_answers[5]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin: const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                  ],
                ),
              ),
              Container(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        top: 10,
                      ),
                      color: const Color(0xffefefef),
                      child: Container(
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 15,
                              bottom: 15,
                            ),
                            child: Text(
                              'FRIENDLINESS TO BOYS AND GIRLS',
                              style: TextStyle(
                                color: Color(0xff0a5b9a),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          )),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[6],
                                            style: const TextStyle(
                                              color: Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        right: 30, left: 15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child: Container(
                                        height: 45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            top: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            right: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            left: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 7),
                                          child:
                                              DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString()
                                                    ? "YES"
                                                    : option == 2.toString()
                                                        ? "NO"
                                                        : "NULL",
                                                child: Text(
                                                  option == 1.toString()
                                                      ? "YES"
                                                      : option == 2.toString()
                                                          ? "NO"
                                                          : "NULL",
                                                  style: TextStyle(
                                                    color: Color(0xff000000),
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                            onChanged: (val) {
                                              setState(() {
                                                if (val == "YES") {
                                                  _answers[6] = 1;
                                                } else if (val == "NO") {
                                                  _answers[6] = 2;
                                                } else if (val == "NULL") {
                                                  _answers[6] = 3;
                                                }
                                                print(_answers[6]);
                                                // print(int.tryParse(val));
                                                // print(int.parse(val));
                                                print((val));
                                              });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[7],
                                            style: const TextStyle(
                                              color: const Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        right: 30, left: 15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child: Container(
                                        height: 45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            top: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            right: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            left: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 7),
                                          child:
                                              DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString()
                                                    ? "YES"
                                                    : option == 2.toString()
                                                        ? "NO"
                                                        : "NULL",
                                                child: Text(
                                                  option == 1.toString()
                                                      ? "YES"
                                                      : option == 2.toString()
                                                          ? "NO"
                                                          : "NULL",
                                                  style: TextStyle(
                                                    color: Color(0xff000000),
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                            onChanged: (val) {
                                              setState(() {
                                                if (val == "YES") {
                                                  _answers[7] = 1;
                                                } else if (val == "NO") {
                                                  _answers[7] = 2;
                                                } else if (val == "NULL") {
                                                  _answers[7] = 3;
                                                }
                                                print(_answers[7]);
                                                // print(int.tryParse(val));
                                                // print(int.parse(val));
                                                print((val));
                                              });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[8],
                                            style: const TextStyle(
                                              color: Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        right: 30, left: 15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child: Container(
                                        height: 45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            top: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            right: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                            left: BorderSide(
                                                width: 0.0,
                                                color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 7),
                                          child:
                                              DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString()
                                                    ? "YES"
                                                    : option == 2.toString()
                                                        ? "NO"
                                                        : "NULL",
                                                child: Text(
                                                  option == 1.toString()
                                                      ? "YES"
                                                      : option == 2.toString()
                                                          ? "NO"
                                                          : "NULL",
                                                  style: TextStyle(
                                                    color: Color(0xff000000),
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                            onChanged: (val) {
                                              setState(() {
                                                if (val == "YES") {
                                                  _answers[8] = 1;
                                                } else if (val == "NO") {
                                                  _answers[8] = 2;
                                                } else if (val == "NULL") {
                                                  _answers[8] = 3;
                                                }
                                                print(_answers[8]);
                                                // print(int.tryParse(val));
                                                // print(int.parse(val));
                                                print((val));
                                              });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                  ],
                ),
              ),
              Container(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        top: 10,
                      ),
                      color: const Color(0xffefefef),
                      child: Container(
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 15,
                              bottom: 15,
                            ),
                            child: Text(
                              'HEALTHY',
                              style: TextStyle(
                                color: Color(0xff0a5b9a),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          )),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[9],
                                            style: const TextStyle(
                                              color: Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[9] = 1;
                                              }else if(val == "NO"){
                                                _answers[9] = 2;
                                              }else if (val == "NULL"){
                                                _answers[9] = 3;
                                              }
                                              print(_answers[9]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[10],
                                            style: const TextStyle(
                                              color: const Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[10] = 1;
                                              }else if(val == "NO"){
                                                _answers[10] = 2;
                                              }else if (val == "NULL"){
                                                _answers[10] = 3;
                                              }
                                              print(_answers[10]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[11],
                                            style: const TextStyle(
                                              color: const Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[11] = 1;
                                              }else if(val == "NO"){
                                                _answers[11] = 2;
                                              }else if (val == "NULL"){
                                                _answers[11] = 3;
                                              }
                                              print(_answers[11]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                  ],
                ),
              ),
              Container(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        top: 10,
                      ),
                      color: const Color(0xffefefef),
                      child: Container(
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 15,
                              bottom: 15,
                            ),
                            child: Text(
                              'INCLUSIVE',
                              style: TextStyle(
                                color: Color(0xff0a5b9a),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          )),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[12],
                                            style: const TextStyle(
                                              color: const Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[12] = 1;
                                              }else if(val == "NO"){
                                                _answers[12] = 2;
                                              }else if (val == "NULL"){
                                                _answers[12] = 3;
                                              }
                                              print(_answers[12]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 5, left: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 0),
                                    child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 15,
                                            bottom: 15,
                                          ),
                                          child: Text(
                                            _questions[13],
                                            style: const TextStyle(
                                              color: Color(0xff0a5b9a),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        )),
                                  ),
                                ),
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(right:30, left:15),
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            top: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            right: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                            left: BorderSide(width: 0.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.symmetric(horizontal:7),
                                          child: DropdownButtonFormField<String>(
                                            value: _currentOption,
                                            items: choice.map((option) {
                                              return DropdownMenuItem(
                                                value: option == 1.toString() ? "YES" : option == 2.toString() ? "NO" : "NULL",
                                                child: Text(option == 1.toString() ? "YES" : option== 2.toString() ? "NO" : "NULL" ,style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val)
                                            { setState(() {
                                              if(val == "YES"){
                                                _answers[13] = 1;
                                              }else if(val == "NO"){
                                                _answers[13] = 2;
                                              }else if (val == "NULL"){
                                                _answers[13] = 3;
                                              }
                                              print(_answers[13]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                            },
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
                            margin: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 30, left: 20),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 0),
                                    child: TextField(
                                      keyboardType: TextInputType.text,
                                      maxLines: null,
                                      textAlign: TextAlign.left,
                                      decoration: InputDecoration(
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
                  ],
                ),
              ),
              Container(
                child: Column(children: [
                  Container(
                    margin: const EdgeInsets.only(
                      top: 10,
                    ),
                    color: const Color(0xffefefef),
                    child: Container(
                        alignment: Alignment.center,
                        child: const Padding(
                          padding: EdgeInsets.only(
                            left: 10,
                            right: 10,
                            top: 15,
                            bottom: 15,
                          ),
                          child: Text(
                            'SAFE AND PROTECTIVE',
                            style: TextStyle(
                              color: Color(0xff0a5b9a),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        )),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 5, left: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex:2,
                                child: Container(
                                  margin: const EdgeInsets.only(right: 0),
                                  child: Container(
                                      alignment: Alignment.topLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 10,
                                          top: 15,
                                          bottom: 15,
                                        ),
                                        child: Text(
                                          _questions[14],
                                          style: const TextStyle(
                                            color: Color(0xff0a5b9a),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                      )),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      right: 30, left: 15),
                                  child: Container(
                                    alignment: Alignment.topLeft,
                                    child: Container(
                                      height: 45,
                                      width: 100,
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                              width: 0.0,
                                              color: Color(0xff0a5b9a)),
                                          top: BorderSide(
                                              width: 0.0,
                                              color: Color(0xff0a5b9a)),
                                          right: BorderSide(
                                              width: 0.0,
                                              color: Color(0xff0a5b9a)),
                                          left: BorderSide(
                                              width: 0.0,
                                              color: Color(0xff0a5b9a)),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 7),
                                        child: DropdownButtonFormField<String>(
                                          value: _currentOption,
                                          items: choice.map((option) {
                                            return DropdownMenuItem(
                                              value: option == 1.toString()
                                                  ? "YES"
                                                  : option == 2.toString()
                                                      ? "NO"
                                                      : "NULL",
                                              child: Text(
                                                option == 1.toString()
                                                    ? "YES"
                                                    : option == 2.toString()
                                                        ? "NO"
                                                        : "NULL",
                                                style: TextStyle(
                                                  color: Color(0xff000000),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                          onChanged: (val) {
                                            setState(() {
                                              if (val == "YES") {
                                                _answers[14] = 1;
                                              } else if (val == "NO") {
                                                _answers[14] = 2;
                                              } else if (val == "NULL") {
                                                _answers[14] = 3;
                                              }
                                              print(_answers[14]);
                                              // print(int.tryParse(val));
                                              // print(int.parse(val));
                                              print((val));
                                            });
                                          },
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
                            bottom: 5,
                          ),
                          child: Container(
                            margin: const EdgeInsets.only(right: 30, left: 20),
                            child: Container(
                              alignment: Alignment.topLeft,
                              child: Container(
                                child: const Padding(
                                  padding: EdgeInsets.only(left: 0),
                                  child: TextField(
                                    keyboardType: TextInputType.text,
                                    maxLines: null,
                                    textAlign: TextAlign.left,
                                    decoration: InputDecoration(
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
                        top: 30, bottom: 50, left: 20, right: 20),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // backgroundColor:const Color(0xff00c66f),
                        minimumSize:  Size(double.infinity, 52),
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
                  //     ],
                  //   ),
                  // ),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
