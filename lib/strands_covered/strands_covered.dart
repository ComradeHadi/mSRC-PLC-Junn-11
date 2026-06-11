import 'dart:convert';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school_class.dart';
import 'package:msrc/models/subject.dart';
import 'package:msrc/models/teacher.dart';
import 'package:msrc/set_term_details/set_term_details.dart';

import '../c.dart';
import '../store.dart';

class StrandsCovered extends StatefulWidget {
  const StrandsCovered({Key? key}) : super(key: key);

  @override
  _StrandsCoveredState createState() => _StrandsCoveredState();
}

class _StrandsCoveredState extends State<StrandsCovered> {
  List<Teacher> teacher_names = [];
  var _currentTeacher;
  int? _currentTeacherNames = null;

  String _school_name = '';
  String _current_term = '';
  String _current_semester = '';
  String _current_year = '';
  String _currentSemesterSessionDays ='';

  var loading = false;

  List errorBag = [];

  int? _currentClasses = -1;
  List<SchoolClass> _classes = [];
  List<Subject> _subjects = [];

  var _kg_subject = [
    {"name": " Numeracy", "id":4,"class_id":1},
    {"name": "Literacy", "id":5,"class_id":1},
    {"name": "OWOP", "id":6,"class_id":1}
  ];
  var _primary_subjects = [
    {"name": "English", "id":3, "class_id":3},
    {"name": "Mathematics", "id":1, "class_id":3},
    {"name": "OWOP", "id":6, "class_id":3},
    {"name": "Science", "id":9, "class_id":3},
    {"name": "French", "id":10, "class_id":3},
    {"name": "P.E", "id":11, "class_id":3},
    {"name": "RME", "id":14, "class_id":3},
    {"name": "Computing", "id":8, "class_id":3},
    {"name": "Ghanaian Language","id":2, "class_id":3},
  ];
  var _jhs_subjects = [
    {"name": "English", "id":3, "class_id":4},
    {"name": "Mathematics", "id": 1, "class_id":4},
    {"name": "OWOP", "id":6, "class_id":4},
    {"name": "Science", "id":9, "class_id":4},
    {"name": "French", "id":10, "class_id":4},
    {"name": "P.E", "id":11, "class_id":4},
    {"name": "RME", "id":14, "class_id":4},
    {"name": "History", "id":7, "class_id":4},
    {"name": "Computing", "id":8, "class_id":4},
    {"name": "Ghanaian Language","id":2, "class_id":4},
    {"name": "Social Studies", "id":13, "class_id":4},
    {"name": "BDT", "id":15, "class_id":4},
    {"name": "Arabic", "id":12, "class_id":4}
  ];

  // List<Subject> _
  var _data_source;
  List<List<TextEditingController>> controllers = [];

  var formKey = GlobalKey<FormState>();

  @override
  void initState() {
    init();
    // fetchTeacher();
    setState(() {
      _data_source = _kg_subject;
    });
    super.initState();
  }

  init() async {
    var school = await Store.getSchool();
    var termDetail = await Store.getCurrentTermDetail();

    if (termDetail['year'] == null) {
      await alertDialog(context, 'Please set termly details');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SetTermDetails()),
      );
    }

    var classes = await Store.getSchoolClasses();

    classes.sort((a, b) => a.id.compareTo(b.id));

    var subjects = await Store.getSubjects();

    setState(() {
      _school_name = school.name;

      _current_term = termDetail['term']!;
      _current_semester = termDetail['sem']!;
      _current_year = termDetail['year']!;
      _currentSemesterSessionDays = termDetail['sem_days']!;

      _classes = classes;
      _currentClasses = _classes[0].id;
      _subjects = subjects;

      for (int i = 0; i <= _data_source.length; i++) {
        List<TextEditingController> list = [];
        list.insert(0, TextEditingController());
        list.insert(1, TextEditingController());
        list.insert(2, TextEditingController());
        controllers.insert(i, list);
      }
    });
fetchTeacher();
  }

  fetchTeacher() async {
    setState(() {
      loading = true;
      _data_source = [];
    });

    // for (int j = 0; j <= _data_source.length; j++) {
    //  setState(() {
    //    controllers[j][0].text ="";
    //  });
    // }

    // showLoaderDialog(context);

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
        //print(res.data['data']);

        print("--TEACHER DATA---------${res.data}--------------");
        print(
            "-- CURRENT TEACHER NAME---------${_currentTeacherNames}--------------");

        // _data_source =res.data['data'][0]['subjects'];

        Store.setTeachers(res.data['data']);

        teacher_names = Teacher.decode(jsonEncode(res.data['data']));

        print(
            "-TEACHER---------${res.data['data'].where((tN) => tN['id'] == _currentTeacherNames)}------------------");
        // _currentTeacherNames = teacher_names[0].id;
        _currentTeacher = res.data['data']
            .firstWhere((tN) => tN['id'] == _currentTeacherNames);


        print("---------CURRENT TEACHER SUBJECTS ----------${_currentTeacher['subjects']}---------");

        if (_currentTeacher['subjects'].isNotEmpty) {
          _data_source = _currentTeacher['subjects'];
          // _data_source = _jhs_subjects;
        }

        if (_currentTeacher['class'].isNotEmpty) {
          // _data_source = _currentTeacher['class'];
          _data_source = _kg_subject;
        }
        if (_currentTeacher['class'].isEmpty &&
            _currentTeacher['subjects'].isEmpty &&
            _currentTeacher['grades'].isEmpty) {
          _data_source = _primary_subjects;
        }

        print(
            "------------CURRENT TEACHER LIST -------${_currentTeacher['class']}------------------------");
        print("------------CURRENT TEACHER SUBJECTS -------${_currentTeacher['subjects']}------------------------");
        print("------------CURRENT TEACHER QUALIFICATION -------${_currentTeacher['qualification']}------------------------");
      }
    } catch (e) {
      print(e);
      teacher_names = await Store.getTeachers();
      // _currentTeacherNames = teacher_names[0].id;
      print(
          "-ERROR TEACHER---------${teacher_names.map((t_n) => print(t_n))} ------------------");

      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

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

  List<Widget> _getSubjects(String? value) {

    // String? info;
    // info = _currentTeacher['qualification'];

    if(_currentTeacher != null){
      value = _currentTeacher['qualification'];
    }

    // if(info == null){
    //   print("NULL");
    // }

    print("------------------INFO-------------------- $value -------------");

    switch(value) {
      case "KG":
        _data_source = _kg_subject;
        break;
      case "Primary":
        _data_source = _primary_subjects;
        break;
      case "JHS":
        _data_source = _jhs_subjects;
        break;
        default:
          _data_source = _kg_subject;
    }

    setState(() {
      for (int i = 0; i <= _data_source.length; i++) {
        List<TextEditingController> list = [];
        list.insert(0, TextEditingController());
        list.insert(1, TextEditingController());
        list.insert(2, TextEditingController());
        controllers.insert(i, list);
      }
    });

    return _data_source.map<Widget>((subject) {
      print("----------------subjects-------------${subject['name']}");
      var index = (_data_source.indexOf(subject));

      print("-INDEX------------${index}----------------");
      print("-CONTROLLERS------------${controllers}----------------");
      return Column(
        children: [
          Container(
            margin: EdgeInsets.only(
              right: 15,
              top: 10,
              bottom: 15,
            ),
            color: Color(0xffe6e7e9),
            child: Container(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 10,
                  right: 20,
                  top: 15,
                  bottom: 15,
                ),
                child: Text(
                  subject['name'],
                  style: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              bottom: 20,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 15),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Color(0xff0a5b9a),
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
                              'Strands Covered',
                              style: TextStyle(
                                color: Color(0xffffffff),
                                fontStyle: FontStyle.italic,
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(right: 0),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: EdgeInsets.only(left: 0),
                                child: TextFormField(
                                  controller:controllers[index][0],
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },
                                  keyboardType: TextInputType.number,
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }).toList();
  }


  var units_covered_object = [];

  //add entry function
  void _addEntry() async {

    // _currentTeacher['subjects'];
    for (int j = 0; j < _data_source.length; j++) {

      print("LOOP DATA  ------- ${_data_source[j]['class_id']}");

      units_covered_object.add(
        {
          "class_id": _data_source[j]['class_id'],
          "subject_id": _data_source[j]['id'],
          "units_covered": controllers[j][0].text,
        },
      );
    }


    await alertDialog(context, 'About to add strands data to entries');


    for(int j=0; j<=_data_source.length; j++){
      controllers[j][0].text="";
      print(controllers[j]=[]);
    }

    print("--STRANDS COVERED---DATA OBJECT-----------$units_covered_object-------------------");

  }


  //submit function
  void submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    if(units_covered_object.isEmpty){
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);


    print("----------------$units_covered_object-------------------");

    // for (int i = 0; i < _classes.length; i++) {
    //   for (int j = 0; j < 3; j++) {
    //     print(i);
    //     print(j);
    //     print(_classes.length);
    //     print(_classes[0].id);
    //     print(_subjects[0].id);
    //
    //     text_books_data_object.add(
    //       {
    //         "class_id": _classes[i].id,
    //         "subject_id": _subjects[j].id,
    //         "number_of_text_books": controllers[i][j].text
    //       },
    //     );
    //   }
    // }

    print("-------HERE2------");

    await alertDialog(context, "About to submit all entries added for all teachers.");

    var dio = Store.dioRun();

    try {
      var token = await Store.getToken();

      print("-------HERE3------");

      var headers = {
        "authorization": "Bearer $token",
        "accept": "application/json"
      };

      var options = Options(headers: headers);

      var body = {
        "term": _current_term,
        "semester": _current_semester,
        "year": _current_year,
        "semester_week_number":_currentSemesterSessionDays,
        "units_covered_object": units_covered_object
      };



      var res =
          await dio.post("$BASE_URL/strands-covered", data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'Strands Covered created successfully');
        print("-----------------HERE4----------------");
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
            'STRANDS COVERED',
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
                color: Color(0xff0a5b9a),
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
                          color: Color(0xffffffff),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    )),
              ),
              Container(
                margin: const EdgeInsets.only(
                  top: 30,
                  left: 15,
                  right: 5,
                ),
                child: Form(
                  key: formKey,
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
                                      padding: EdgeInsets.only(bottom: 30),
                                      child: Text(
                                        'Term $_current_term',
                                        style: const TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ),),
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
                                          color: Color(0xff000000),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ),),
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
                                      padding: EdgeInsets.only(bottom: 30),
                                      child: Text(
                                        _current_year,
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
                        margin: EdgeInsets.only(
                          bottom: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.only(right: 15),
                              child: Container(
                                  alignment: Alignment.topLeft,
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      'Name of Teacher',
                                      style: TextStyle(
                                        color: Color(0xff0a5b9a),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  )),
                            ),
                            Container(
                              margin: EdgeInsets.only(right: 10, left: 10),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  height: 45,
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          width: 1.0, color: Color(0xff0a5b9a)),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(0),
                                    child: DropdownButtonFormField<int>(
                                      hint: Text('Select Teacher'),
                                      value: _currentTeacherNames,
                                      items: teacher_names.map((teacher) {
                                        return DropdownMenuItem(
                                          value: teacher.id,
                                          child: Text(
                                            '${teacher.first_name} ${teacher.last_name}',
                                            style: const TextStyle(
                                              color: Color(0xff000000),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (val) => {
                                        setState(
                                            () => _currentTeacherNames = val),
                                        print(
                                            "--------NEW TEACHER SELECTED---------------- ${_currentTeacherNames}"),
                                        init(),
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      loading
                          ? const CircularProgressIndicator()
                          : Column(
                              children: [
                                ..._getSubjects(null),
                              ],
                            )

                      // ...getBody(),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  bottom: 30,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 40, right: 16),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            // backgroundColor:Colors.lightBlue,
                            minimumSize: Size(double.infinity, 52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5.0),
                              side: BorderSide(color: Colors.lightBlue),
                            ),
                          ),
                          onPressed: _addEntry,
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Text(
                              '+ Add Entry',
                              style: TextStyle(
                                color: Color(0xffffffff),
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 40, right: 16),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            // backgroundColor:Color(0xff00c66f),
                            minimumSize: Size(double.infinity, 52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5.0),
                              side: BorderSide(color: Color(0xff00c66f)),
                            ),
                          ),
                          onPressed:submit,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 8, right: 8, bottom: 8, left: 30),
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
                                  color: Color(0xffffffff),
                                  size: 30.0,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
