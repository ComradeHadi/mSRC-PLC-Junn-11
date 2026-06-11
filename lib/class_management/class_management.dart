import 'dart:convert';

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/teacher.dart';
import 'package:msrc/weekly_report/weekly_report.dart';
import 'dart:math' as math;

import '../c.dart';
import '../store.dart'; // import this
enum SingingCharacter { male, female }

class ClassManagement extends StatefulWidget {
  const ClassManagement({ Key? key}) : super(key: key);

  @override
  _ClassManagementState createState() => _ClassManagementState();

}

class _ClassManagementState extends State<ClassManagement> {
  SingingCharacter? _character = SingingCharacter.male;

  List<Teacher> teacher_names = [];
  int? _currentTeacherNames = 0;

  final controls = ['good','fair','poor','not prepared','N/A',];
  String? _currentControls= 'good';

  final behaviours = ['good','fair','poor','not prepared','N/A',];
  String? _currentBehaviours= 'good';

  final participations = ['good','fair','poor','not prepared','N/A',];
  String? _currentParticipations= 'good';

  final disciplines = ['good','fair','poor','not prepared','N/A',];
  String? _currentDisciplines= 'good';


  String _current_day = '';
  String _current_week = '';
  String _current_term = '';
  String _current_semester = '';
  String _current_year = '';

  String _school_name = '';
  int _current_school_id = -1;

  var loading = false;
  var formKey = GlobalKey<FormState>();

  List errorBag = [];

  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    fetchTeacher();
    var school = await Store.getSchool();
    var termDetail = await Store.getCurrentTermDetail();

    setState(() {
      _school_name = school.name;
      _current_school_id = school.id;
      _current_day = termDetail['day']!;
      _current_week = termDetail['week']!;
      _current_term = termDetail['term']!;
      _current_semester = termDetail['sem']!;
      _current_year = termDetail['year']!;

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
              // //backgroundColor: Color(0xfff1f1f1),
              elevation: 0,
              leading: Builder(
                builder: (BuildContext context) {
                  return Container(
                    height:45,
                    width:45,
                    child: Padding(
                      padding:  EdgeInsets.all(10),
                      child: Image.asset('assets/images/app_icon.png'),

                    ),
                  );
                },
              ),
              title: const Text('CLASS MANAGEMENT', style: TextStyle(color: Color(0xff000000), fontSize: 18,fontWeight: FontWeight.w400),),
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
                      color: Color(0xff0a5b9a),
                      child: Container(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                            child: Text(_school_name,style: TextStyle(color: Color(0xffffffff), fontSize: 16, fontWeight: FontWeight.w400,),),
                          )
                      ),
                    ),
                    getHeader(),
                    Container(
                      margin: EdgeInsets.only(bottom:20,),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right:15),

                            child: Container(

                                alignment: Alignment.topLeft,
                                child:const Padding(
                                  padding: EdgeInsets.only(left:10,right:10,bottom:10,),
                                  child: Text('Name of Teacher',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                )
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(right:10,left:10),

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
                                  child:  DropdownButtonFormField<int>(

                                    value: _currentTeacherNames,
                                    items: teacher_names.map((teacher) {
                                      return DropdownMenuItem(
                                        value: teacher.id,
                                        child: Text('${teacher.first_name} ${teacher.last_name}',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                      );
                                    }).toList(),
                                    onChanged: (val) => setState(() => _currentTeacherNames = val),
                                  ),


                                ),
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom:20,),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right:15),

                            child: Container(

                                alignment: Alignment.topLeft,
                                child:const Padding(
                                  padding: EdgeInsets.only(left:10,right:10,top:15,bottom:10,),
                                  child: Text('Class Control',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                )
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(right:10,left:10),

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
                                  child: DropdownButtonFormField<String>(

                                    value: _currentControls,
                                    items: controls.map((control) {
                                      return DropdownMenuItem(
                                        value: control,
                                        child: Text('$control',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                      );
                                    }).toList(),
                                    onChanged: (val) => setState(() => _currentControls = val),
                                  ),


                                ),
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom:20,),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right:15),

                            child: Container(

                                alignment: Alignment.topLeft,
                                child:const Padding(
                                  padding: EdgeInsets.only(left:10,right:10,top:15,bottom:10,),
                                  child: Text('Children Behaviour',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                )
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(right:10,left:10),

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
                                  child: DropdownButtonFormField<String>(

                                    value: _currentBehaviours,
                                    items: behaviours.map((behaviour) {
                                      return DropdownMenuItem(
                                        value: behaviour,
                                        child: Text('$behaviour',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                      );
                                    }).toList(),
                                    onChanged: (val) => setState(() => _currentBehaviours = val),
                                  ),


                                ),
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom:20,),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right:15),

                            child: Container(

                                alignment: Alignment.topLeft,
                                child:const Padding(
                                  padding: EdgeInsets.only(left:10,right:10,top:15,bottom:10,),
                                  child: Text('Children Participation',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                )
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(right:10,left:10),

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
                                  child: DropdownButtonFormField<String>(

                                    value: _currentParticipations,
                                    items: participations.map((participation) {
                                      return DropdownMenuItem(
                                        value: participation,
                                        child: Text('$participation',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                      );
                                    }).toList(),
                                    onChanged: (val) => setState(() => _currentParticipations = val),
                                  ),


                                ),
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom:20,),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right:15),

                            child: Container(

                                alignment: Alignment.topLeft,
                                child:const Padding(
                                  padding: EdgeInsets.only(left:10,right:10,top:15,bottom:10,),
                                  child: Text('Teacher Discipline',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                )
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(right:10,left:10),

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
                                  child: DropdownButtonFormField<String>(

                                    value: _currentDisciplines,
                                    items: disciplines.map((discipline) {
                                      return DropdownMenuItem(
                                        value: discipline,
                                        child: Text('$discipline',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                      );
                                    }).toList(),
                                    onChanged: (val) => setState(() => _currentDisciplines = val),
                                  ),


                                ),
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left:15,right:5,),
                      child: Column(
                        children: [

                          Container(
                            margin: EdgeInsets.only(bottom:30,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(top: 40,right:16),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        // backgroundColor:Colors.lightBlue,
                                        minimumSize: Size(double.infinity, 52),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:  BorderRadius.circular(5.0),
                                          side: BorderSide(color: Colors.lightBlue),
                                        ),
                                      ),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => WeeklyReport()),
                                        );
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: Text('+ Add Entry',style: TextStyle(color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.w400,),),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    margin: EdgeInsets.only(top: 40,right:16),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        // backgroundColor:Color(0xff00c66f),
                                        minimumSize: Size(double.infinity, 52),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:  BorderRadius.circular(5.0),
                                          side: BorderSide(color: Color(0xff00c66f)),
                                        ),
                                      ),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => WeeklyReport()),
                                        );
                                      },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(top:8,right:8,bottom:8,left:30),
                                            child: Text('Next',style: TextStyle(color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.w400,),),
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
                  ],
                )
            )

        )
    );
  }

  Widget getHeader(){
    return Container(
      margin: EdgeInsets.only(top:30,left:15,right:5,),
      child: Container(
        margin: EdgeInsets.only(bottom:0,),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child:Container(
                margin: EdgeInsets.only(right:15),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        child: Padding(
                          padding: EdgeInsets.only(bottom:30),
                          child: Text('Week $_current_week',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                        )
                    ),

                  ],
                ),
              ),


            ),
            Expanded(
              child:Container(
                margin: EdgeInsets.only(right:15),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        child: Padding(
                          padding: EdgeInsets.only(bottom:30),
                          child: Text('Semester $_current_semester',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                        )
                    ),

                  ],
                ),
              ),


            ),
            Expanded(
              child:Container(
                margin: EdgeInsets.only(right:15),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        child: Padding(
                          padding: EdgeInsets.only(bottom:30),
                          child: Text(_current_year,style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                        )
                    ),

                  ],
                ),
              ),


            ),
            Expanded(
              child:Container(
                margin: EdgeInsets.only(right:15),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        child: Padding(
                          padding: EdgeInsets.only(bottom:30),
                          child: Text('$_current_day Days',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                        )
                    ),
                  ],
                ),
              ),


            ),

          ],
        ),
      ),
    );
  }

  fetchTeacher() async {

    setState(() {
      loading = true;
    });

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();
    try {
      var res = await dio.get("$BASE_URL/teachers", options: options);

      if (res.data['success']) {

        //print(res.data['data']);

        Store.setTeachers(res.data['data']);

        teacher_names = Teacher.decode(jsonEncode(res.data['data']));
        _currentTeacherNames = teacher_names[0].id;

      }
    } catch (e) {
      print(e);
      teacher_names = await Store.getTeachers();

      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        Map errors = e.response?.data['errors'];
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

  submit() async {
    errorBag.clear();
    //
    //   if ( !formKey.currentState!.validate()) {
    //     return;
    //   }

      setState(() {
        loading = true;
      });
    //
      showLoaderDialog(context);

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);
    var body = {
      "week_number":_current_week,
      "term":_current_term,
      "semester":_current_semester,
      "year":_current_year,
      "teacher_id":_currentTeacherNames,
      "reason_of_absence":"",
      "school_session_days":30,
      "position":20,
      "units_covered":[
        {
          "subject_id":3,
          "units_covered":12
        }
      ],

      "full_teacher_weekly_data":
      [{
        "class_id":9,

        "special_needs":{
          "boys":25,
          "girls":12

        },
        "normal":{
          "boys":2,
          "girls":20
        }

      }
      ]

    };

    var dio = Store.dioRun();
      try {
        var res = await dio.post("$BASE_URL/login", data: body, options: options);

        if (res.data['success']) {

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
          alertDialog(context,errorBag.toString(), status : 'Error');

        }
      }

    setState(() {
      loading = false;
    });
  }
}

