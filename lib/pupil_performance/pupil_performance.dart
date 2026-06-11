import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school_class.dart';
import 'package:msrc/models/subject.dart';
import 'package:msrc/set_term_details/set_term_details.dart';
import 'package:msrc/weekly_report/weekly_report.dart';
import 'dart:math' as math;

import '../c.dart';
import '../store.dart'; // import this

class PupilPerformance extends StatefulWidget {
  const PupilPerformance({ Key? key}) : super(key: key);

  @override
  _PupilPerformanceState createState() => _PupilPerformanceState();

}

class _PupilPerformanceState extends State<PupilPerformance> {

  String _school_name = '';
  String _current_term = '';
  String _current_semester = '';
  String _current_year = '';
  String _currentSemesterSessionDays ='';

  var loading = false;

  List errorBag = [];

  List<SchoolClass> _classes = [];

  int? _currentClasses= -1;

  List<Subject> _subjects = [];

  List<List<TextEditingController>> controllers = [];

  var _kg_1_subject = [
    {"name": " Numeracy", "id": 4, "class_id": 1},
    {"name": "Literacy", "id": 5, "class_id": 1},
    {"name": "OWOP", "id": 6, "class_id": 1}
  ];

  var _kg_2_subject = [
    {"name": " Numeracy", "id": 4, "class_id": 2},
    {"name": "Literacy", "id": 5, "class_id": 2},
    {"name": "OWOP", "id": 6, "class_id": 2}
  ];
  var _primary_1_subjects = [
    {"name": "English", "id": 3, "class_id": 3},
    {"name": "Mathematics", "id": 1, "class_id": 3},
    {"name": "OWOP", "id": 6, "class_id": 3},
    {"name": "Science", "id": 9, "class_id": 3},
    {"name": "French", "id": 10, "class_id": 3},
    {"name": "P.E", "id": 11, "class_id": 3},
    {"name": "RME", "id": 14, "class_id": 3},
    {"name": "Computing", "id": 8, "class_id": 3},
    {"name": "Ghanaian Language", "id": 2, "class_id": 3},
  ];

  var _primary_2_subjects = [
    {"name": "English", "id": 3, "class_id": 4},
    {"name": "Mathematics", "id": 1, "class_id": 4},
    {"name": "OWOP", "id": 6, "class_id": 4},
    {"name": "Science", "id": 9, "class_id": 4},
    {"name": "French", "id": 10, "class_id": 4},
    {"name": "P.E", "id": 11, "class_id": 4},
    {"name": "RME", "id": 14, "class_id": 4},
    {"name": "Computing", "id": 8, "class_id": 4},
    {"name": "Ghanaian Language", "id": 2, "class_id": 4},
  ];
  var _primary_3_subjects = [
    {"name": "English", "id": 3, "class_id": 5},
    {"name": "Mathematics", "id": 1, "class_id": 5},
    {"name": "OWOP", "id": 6, "class_id": 5},
    {"name": "Science", "id": 9, "class_id": 5},
    {"name": "French", "id": 10, "class_id": 5},
    {"name": "P.E", "id": 11, "class_id": 5},
    {"name": "RME", "id": 14, "class_id": 5},
    {"name": "Computing", "id": 8, "class_id": 5},
    {"name": "Ghanaian Language", "id": 2, "class_id": 5},
  ];

  var _primary_4_subjects = [
    {"name": "English", "id": 3, "class_id": 6},
    {"name": "Mathematics", "id": 1, "class_id": 6},
    {"name": "OWOP", "id": 6, "class_id": 6},
    {"name": "Science", "id": 9, "class_id": 6},
    {"name": "French", "id": 10, "class_id": 6},
    {"name": "P.E", "id": 11, "class_id": 6},
    {"name": "RME", "id": 14, "class_id": 6},
    {"name": "Computing", "id": 8, "class_id": 6},
    {"name": "Ghanaian Language", "id": 2, "class_id": 6},
  ];

  var _primary_5_subjects = [
    {"name": "English", "id": 3, "class_id": 7},
    {"name": "Mathematics", "id": 1, "class_id": 7},
    {"name": "OWOP", "id": 6, "class_id": 7},
    {"name": "Science", "id": 9, "class_id": 7},
    {"name": "French", "id": 10, "class_id": 7},
    {"name": "P.E", "id": 11, "class_id": 7},
    {"name": "RME", "id": 14, "class_id": 7},
    {"name": "Computing", "id": 8, "class_id": 7},
    {"name": "Ghanaian Language", "id": 2, "class_id": 7},
  ];

  var _primary_6_subjects = [
    {"name": "English", "id": 3, "class_id": 8},
    {"name": "Mathematics", "id": 1, "class_id": 8},
    {"name": "OWOP", "id": 6, "class_id": 8},
    {"name": "Science", "id": 9, "class_id": 8},
    {"name": "French", "id": 10, "class_id": 8},
    {"name": "P.E", "id": 11, "class_id": 8},
    {"name": "RME", "id": 14, "class_id": 8},
    {"name": "Computing", "id": 8, "class_id": 8},
    {"name": "Ghanaian Language", "id": 2, "class_id": 8},
  ];

  var _jhs_1_subjects = [
    {"name": "English", "id": 3, "class_id": 9},
    {"name": "Mathematics", "id": 1, "class_id": 9},
    {"name": "OWOP", "id": 6, "class_id": 9},
    {"name": "Science", "id": 9, "class_id": 9},
    {"name": "French", "id": 10, "class_id": 9},
    {"name": "P.E", "id": 11, "class_id": 9},
    {"name": "RME", "id": 14, "class_id": 9},
    {"name": "History", "id": 7, "class_id": 9},
    {"name": "Computing", "id": 8, "class_id": 9},
    {"name": "Ghanaian Language", "id": 2, "class_id": 9},
    {"name": "Social Studies", "id": 13, "class_id": 9},
    {"name": "BDT", "id": 15, "class_id": 9},
    {"name": "Arabic", "id": 12, "class_id": 9}
  ];

  var _jhs_2_subjects = [
    {"name": "English", "id": 3, "class_id": 10},
    {"name": "Mathematics", "id": 1, "class_id": 10},
    {"name": "OWOP", "id": 6, "class_id": 10},
    {"name": "Science", "id": 9, "class_id": 10},
    {"name": "French", "id": 10, "class_id": 10},
    {"name": "P.E", "id": 11, "class_id": 10},
    {"name": "RME", "id": 14, "class_id": 10},
    {"name": "History", "id": 7, "class_id": 10},
    {"name": "Computing", "id": 8, "class_id": 10},
    {"name": "Ghanaian Language", "id": 2, "class_id": 10},
    {"name": "Social Studies", "id": 13, "class_id": 10},
    {"name": "BDT", "id": 15, "class_id": 10},
    {"name": "Arabic", "id": 12, "class_id": 10}
  ];

  var _jhs_3_subjects = [
    {"name": "English", "id": 3, "class_id": 11},
    {"name": "Mathematics", "id": 1, "class_id": 11},
    {"name": "OWOP", "id": 6, "class_id": 11},
    {"name": "Science", "id": 9, "class_id": 11},
    {"name": "French", "id": 10, "class_id": 11},
    {"name": "P.E", "id": 11, "class_id": 11},
    {"name": "RME", "id": 14, "class_id": 11},
    {"name": "History", "id": 7, "class_id": 11},
    {"name": "Computing", "id": 8, "class_id": 11},
    {"name": "Ghanaian Language", "id": 2, "class_id": 11},
    {"name": "Social Studies", "id": 13, "class_id": 11},
    {"name": "BDT", "id": 15, "class_id": 11},
    {"name": "Arabic", "id": 12, "class_id": 11}
  ];


  var formKey = GlobalKey<FormState>();
  var _data_source;
  @override
  void initState() {
    init();
    setState(() {
      _data_source = _kg_1_subject;
    });
    super.initState();
  }

  init() async {
    var school = await Store.getSchool();
    var termDetail = await Store.getCurrentTermDetail();

    if(termDetail['year'] == null
    ) {
      await alertDialog(context, 'Please set termly details');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SetTermDetails()),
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
  }


  List<Widget> getSubjects(int? value){

    switch(value) {
      case 1:
        _data_source = _kg_1_subject;
        break;
      case 2:
        _data_source = _kg_2_subject;
        break;
      case 3:
        _data_source = _primary_1_subjects;
        break;
      case 4:
        _data_source = _primary_2_subjects;
        break;
      case 5:
        _data_source = _primary_3_subjects;
        break;
      case 6:
        _data_source = _primary_4_subjects;
        break;
      case 7:
        _data_source = _primary_5_subjects;
        break;
      case 8:
        _data_source = _primary_6_subjects;
        break;
      case 9:
        _data_source = _jhs_1_subjects;
        break;
      case 10:
        _data_source = _jhs_2_subjects;
        break;
      case 11:
        _data_source = _jhs_3_subjects;
        break;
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

      print("----------------subjects-------------${_data_source.length}");
      print("----------------subjects-------------${subject}");
      print("----------------subjects-------------${subject['name']}");

      var index = _data_source.indexOf(subject);
      return  Column(
        children: [
          Container(
            margin: const EdgeInsets.only(right:15,top:10,bottom:15,),
            color: const Color(0xffe6e7e9),
            child: Container(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(left:10,right:20,top:15,bottom:15,),
                  child: Text(subject['name'],style: const TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                )
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom:20,),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child:Container(
                    margin: const EdgeInsets.only(right:15),

                    child: Column(
                      children: [
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xff0a5b9a),
                            ),
                            alignment: Alignment.center,
                            child:const Padding(
                              padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                              child: Text('Average Score.',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                            )
                        ),
                        Container(
                          margin: const EdgeInsets.only(right:0),

                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height:45,
                              child:  Padding(
                                padding: const EdgeInsets.only(left:0),
                                child: TextFormField(
                                  controller: controllers[index][0],
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(

                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                ),

                Expanded(
                  child:Container(
                    margin: const EdgeInsets.only(right:15),

                    child: Column(
                      children: [
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xff0a5b9a),
                            ),
                            alignment: Alignment.center,
                            child:const Padding(
                              padding: EdgeInsets.only(left:5,right:5,top:15,bottom:15,),
                              child: Text('Student Above Average',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                            )
                        ),
                        Container(
                          margin: const EdgeInsets.only(right:0),

                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height:45,
                              child:  Padding(
                                padding: const EdgeInsets.only(left:0),
                                child: TextFormField(
                                  controller: controllers[index][1],
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(

                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),                                      ],
                    ),
                  ),


                ),
                Expanded(
                  child:Container(
                    margin: const EdgeInsets.only(right:15),

                    child: Column(
                      children: [
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xff0a5b9a),
                            ),
                            alignment: Alignment.center,
                            child:const Padding(
                              padding: EdgeInsets.only(left:5,right:5,top:15,bottom:15,),
                              child: Text('Student Below Average',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                            )
                        ),
                        Container(
                          margin: const EdgeInsets.only(right:0),

                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height:45,
                              child:  Padding(
                                padding: const EdgeInsets.only(left:0),
                                child: TextFormField(
                                  controller: controllers[index][2],
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "required";
                                    }
                                  },
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  decoration: const InputDecoration(

                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: Color(0xff0a5b9a)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                      ),
                                      hintText: ' ', hintStyle: TextStyle(color: Color(0xff000000),fontSize: 16, fontWeight: FontWeight.w600)
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),                                      ],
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


  var exams_performance_data_object = [];

  void _addEntry() async {

    for (int j = 0; j < _data_source.length; j++) {

      exams_performance_data_object.add(
        {
          "class_id": _data_source[j]["class_id"],
          "subject_id": _data_source[j]["id"],
          "average_score": controllers[j][0].text,
          "number_of_people_above_average": controllers[j][1].text,
          "number_of_people_below_average":controllers[j][2].text,
        },
      );
    }

    await alertDialog(context, 'About to add pupil performance for the selected grade to the entries.');

    for(int j=0; j<=_data_source.length; j++){
      controllers[j][0].text="";
      controllers[j][1].text="";
      controllers[j][2].text="";
      print(controllers[j]=[]);
    }

    print("----------------$exams_performance_data_object -------------------");

  }



  void submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    if(exams_performance_data_object.isEmpty){
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    await alertDialog(context, "About to submit all entries added for all grades.");

    print("----------------$exams_performance_data_object-------------------");

    var dio = Store.dioRun();

    try {
      var token = await Store.getToken();

      var headers = {
        "authorization": "Bearer $token",
        "accept": "application/json"
      };

      var options = Options(headers: headers);


      var body = {
        "term":_current_term,
        "semester":_current_semester,
        "year":_current_year,
        "semester_week_number":_currentSemesterSessionDays,
        "exams_performance_data_object":exams_performance_data_object

      };



      var res =
      await dio.post("$BASE_URL/student/performance", data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {

        await alertDialog(context, 'Student Performance Created Successfully');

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

  void addEntry() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var exams_performance_data_object = [];

    for (int j = 0; j < _data_source.length; j++) {

      exams_performance_data_object.add(
        {
          "class_id": _currentClasses,
          "subject_id": _data_source[j]["id"],
          "average_score": controllers[j][0].text,
          "number_of_people_above_average": controllers[j][1].text,
          "number_of_people_below_average":controllers[j][2].text,

        },
      );

    }

    var dio = Store.dioRun();

    try {
      var token = await Store.getToken();

      var headers = {
        "authorization": "Bearer $token",
        "accept": "application/json"
      };

      var options = Options(headers: headers);


      var body = {
        "term":_current_term,
        "semester":_current_semester,
        "year":_current_year,
        "exams_performance_data_object":exams_performance_data_object

      };



      var res =
      await dio.post("$BASE_URL/student/performance", data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {

        await alertDialog(context, 'student performance created successfully');

        // Navigator.pop(context);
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
                    height:45,
                    width:45,
                    child: Padding(
                      padding:  const EdgeInsets.all(10),
                      child: Image.asset('assets/images/app_icon.png'),

                    ),
                  );
                },
              ),
              title: const Text('PUPIL PERFORMANCE', style: TextStyle(color: Color(0xff000000), fontSize: 18,fontWeight: FontWeight.w400),),
              actions: <Widget>[
                PopupMenuButton(
                  onSelected: (result) async {
                    if(result == 0){
                      Navigator.of(context).pop();
                    }

                  },

                  icon:const Icon(
                    Icons.more_vert_outlined,
                    color: Color(0xffC6C6C6),
                    size: 30.0,


                  ),
                  offset: Offset(0, kToolbarHeight),

                  itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                    const PopupMenuItem(
                      child:Padding(
                        padding: EdgeInsets.only(left:8.0,right: 25),
                        child: Text('Back',style: TextStyle(color: Color(0xff3e3956), fontSize: 20,fontWeight: FontWeight.w400),),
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
                            padding: const EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                            child: Text(_school_name,style: const TextStyle(color: Color(0xffffffff), fontSize: 16, fontWeight: FontWeight.w400,),),
                          )
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top:30,left:15,right:5,),
                      child: Form(
                        key:formKey,
                        child: Column(
                          children: [

                            Container(
                              margin: const EdgeInsets.only(bottom:0,),

                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child:Container(
                                      margin: const EdgeInsets.only(right:15),

                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                              child: Padding(
                                                padding: const EdgeInsets.only(bottom:30),
                                                child: Text('Term $_current_term',style: const TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                                              )
                                          ),

                                        ],
                                      ),
                                    ),


                                  ),

                                  Expanded(
                                    child:Container(
                                      margin: const EdgeInsets.only(right:15),

                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                              child: Padding(
                                                padding: const EdgeInsets.only(bottom:30),
                                                child: Text('Semester $_current_semester ',style: const TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                                              )
                                          ),

                                        ],
                                      ),
                                    ),


                                  ),
                                  Expanded(
                                    child:Container(
                                      margin: const EdgeInsets.only(right:15),

                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                              child: Padding(
                                                padding: const EdgeInsets.only(bottom:30),
                                                child: Text(_current_year,style: const TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                                              )
                                          ),

                                        ],
                                      ),
                                    ),


                                  ),

                                ],
                              ),
                            ),

                            Container(
                              margin: const EdgeInsets.only(bottom:20,),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(

                                    child: Container(

                                        alignment: Alignment.topLeft,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:0,right:0,),
                                          child: Text('Grade',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),

                                  Container(
                                    margin: const EdgeInsets.only(right:10,left:0),

                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child:  Container(
                                        height:45,
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                                          ),
                                        ),
                                        child:Padding(
                                          padding: const EdgeInsets.all(0),
                                          child: DropdownButtonFormField<int>(

                                            value: _currentClasses,
                                            items: _classes.map((classes) {
                                              return DropdownMenuItem(
                                                value: classes.id,
                                                child: Text('${classes.name}',style: const TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentClasses = val),
                                          ),


                                        ),
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                            ...getSubjects(_currentClasses),

                            Container(
                              margin: const EdgeInsets.only(bottom:5),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(right:15),

                                    child: Container(

                                        alignment: Alignment.topLeft,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:10,),
                                          child: Text('Comment',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),

                                  Container(
                                    margin: const EdgeInsets.only(right:10,left:10),

                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      child: Container(
                                        child: const Padding(
                                          padding: EdgeInsets.only(left:0),
                                          child: TextField(
                                            keyboardType: TextInputType.text,
                                            maxLines: null,
                                            textAlign: TextAlign.left,
                                            decoration: InputDecoration(

                                                enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(color: Color(0xff0a5b9a)),
                                                ),
                                                focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                                ),
                                                border: OutlineInputBorder(
                                                  borderSide: BorderSide(color:Color(0xff0a5b9a)),
                                                ),
                                                hintText: '', hintStyle: TextStyle(color: Color(0xffc8ccd0),fontSize: 16, fontWeight: FontWeight.w400)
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
                    ),

                    Container(
                      margin: const EdgeInsets.only(left:15,right:5,bottom:50,),
                      child: Column(
                        children: [

                          Container(
                            margin: const EdgeInsets.only(bottom:30,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: const EdgeInsets.only(top: 40,right:16),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        // backgroundColor:Colors.lightBlue,
                                        minimumSize: Size(double.infinity, 52),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:  BorderRadius.circular(5.0),
                                          side: const BorderSide(color: Colors.lightBlue),
                                        ),
                                      ),
                                      onPressed: _addEntry,
                                      child: const Padding(
                                        padding: EdgeInsets.all(5),
                                        child: Text('+ Add Entry',style: TextStyle(color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.w400,),),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(top: 40,right:16),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        // backgroundColor:const Color(0xff00c66f),
                                        minimumSize: Size(double.infinity, 52),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:  BorderRadius.circular(5.0),
                                          side: const BorderSide(color: Color(0xff00c66f)),
                                        ),
                                      ),
                                      onPressed: submit,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(top:8,right:8,bottom:8,left:30),
                                            child: Text('Submit',style: TextStyle(color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.w400,),),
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
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                )
            )
        )
    );
  }
}