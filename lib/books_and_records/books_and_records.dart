import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/set_term_details/set_term_details.dart';
import 'dart:math' as math;

import '../c.dart';
import '../store.dart'; // import this

class BooksAndRecord extends StatefulWidget {
  const BooksAndRecord({ Key? key}) : super(key: key);

  @override
  _BooksAndRecordState createState() => _BooksAndRecordState();

}

class _BooksAndRecordState extends State<BooksAndRecord> {
  //Tak of 1. Continuous assessment, Cumulative Record Cards ----------- DONE

  final availability = ['Yes','No'];
  String? _currentAdmissionRegister;
  String? _currentClassRegister;
  String? __currentTeacherAttendanceRegister;
  String? _currentLogBook;
  String? _currentVisitorRegister;
  String? _currentSBA;
  String? _currentMovementBook;
  String? _currentSPIP;
  String? _currentInventoryBook;



  String _school_name = '';
  String _current_term = '';
  String _current_semester = '';
  String _current_year = '';
  String _currentSemesterSessionDays ='';

  var loading = false;

  List errorBag = [];

  TextEditingController amountController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  void initState() {
    init();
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
        MaterialPageRoute(builder: (context) => SetTermDetails()),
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


  //error : The circuit id field is required
  void submit() async {
    errorBag.clear();

    if(_currentAdmissionRegister == null || _currentClassRegister == null || __currentTeacherAttendanceRegister == null
    || _currentLogBook == null || _currentVisitorRegister == null || _currentSBA == null
    || _currentMovementBook == null || _currentSPIP ==null || _currentSBA == null){
      await alertDialog(context, "All input fields are required");
      return;
    }

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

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
        "record_books_data_object": {
          "admission_register":_currentAdmissionRegister,
          "class_register":_currentClassRegister,
          "teacher_attendance_register":__currentTeacherAttendanceRegister,
          "sba":_currentSBA,
          "visitors_log":_currentVisitorRegister,
          "log_book":_currentLogBook,
          "movement_register":_currentMovementBook,
          "school_performance_improvement_plan":_currentSPIP,
          "inventory_books":_currentInventoryBook,
        },
      };


      var res =
      await dio.post("$BASE_URL/record-book", data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {

        print('record-book created successfully');
        await alertDialog(context, 'School Record Books created successfully');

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
              title: const Text('SCHOOL RECORDS', style: TextStyle(color: Color(0xff000000), fontSize: 18,fontWeight: FontWeight.w400),),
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
                    Container(
                      margin: EdgeInsets.only(top:30,left:15,right:5,),
                      child: Column(
                        children: [

                          Container(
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
                                              child: Text('Term $_current_term',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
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

                              ],
                            ),
                          ),
                          Container(

                            child: Container(
                                margin:EdgeInsets.only(bottom:10,top:0),
                                alignment: Alignment.topLeft,
                                child:const Padding(
                                  padding: EdgeInsets.only(left:0,right:0,),
                                  child: Text("Were there problems with the following",style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                )
                            ),
                          ),

                          Container(
                            margin: EdgeInsets.only(bottom:10,top:10),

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
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Records/Performance',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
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
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Availability',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('Admission Register',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentAdmissionRegister,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentAdmissionRegister = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('Class Register ',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentClassRegister,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentClassRegister = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('Teacher Attendance Register',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: __currentTeacherAttendanceRegister,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => __currentTeacherAttendanceRegister = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('Log Book',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentLogBook,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentLogBook = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('Visitors Register',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentVisitorRegister,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentVisitorRegister = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('SBA',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentSBA,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentSBA = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('Movement Book',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentMovementBook,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentMovementBook = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('SPIP',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentSPIP,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentSPIP = val),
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
                            margin: EdgeInsets.only(bottom:20,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: Color(0xff0a5b9a),
                                        ),
                                        alignment: Alignment.center,
                                        child:const Padding(
                                          padding: EdgeInsets.only(left:10,right:10,top:15,bottom:15,),
                                          child: Text('SMB',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
                                        )
                                    ),
                                  ),


                                ),

                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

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

                                            value: _currentInventoryBook,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentInventoryBook = val),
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
                            margin: EdgeInsets.only(bottom:5),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(right:15),

                                  child: Container(

                                      alignment: Alignment.topLeft,
                                      child:const Padding(
                                        padding: EdgeInsets.only(left:5,right:10,top:15,bottom:10,),
                                        child: Text('Comment',style: TextStyle(color: Color(0xff0a5b9a), fontSize: 16, fontWeight: FontWeight.w300,),),
                                      )
                                  ),
                                ),

                                Container(
                                  margin: EdgeInsets.only(right:15,left:5),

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

                    Container(
                      margin: EdgeInsets.only(top: 20,bottom: 100,left:20,right:20),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          // backgroundColor:Color(0xff00c66f),
                          minimumSize: Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius:  BorderRadius.circular(5.0),
                            side: BorderSide(color: Color(0xff00c66f)),
                          ),
                        ),
                        onPressed: submit,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top:8,right:8,bottom:8,left:130),
                              child: Text('Submit',style: TextStyle(color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.w400,),),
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
                  ],
                )
            )

        )
    );
  }
}