import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/set_term_details/set_term_details.dart';
import 'dart:math' as math;

import '../c.dart';
import '../store.dart'; // import this

class Security extends StatefulWidget {
  const Security({ Key? key}) : super(key: key);

  @override
  _SecurityState createState() => _SecurityState();

}

class _SecurityState extends State<Security> {

  final availability = ['Available','Not Functional','Not Available'];
  String? _currentGated;
  String? _currentWalled;
  String? _currentLights;
  String? _currentSecurityMan;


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

    print(termDetail);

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


  void submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }
    if (
        _currentGated == null ||
        _currentWalled == null ||
        _currentLights == null ||
        _currentSecurityMan == null) {
      await alertDialog(context, "All input fields are required");
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var security_data_object = [];


    security_data_object.addAll(
        [
          {
            "measure_item":"Gated",
            "status":_currentGated
          },
          {
            "measure_item":"Walled/Fenced",
            "status":_currentWalled
          },
          {
            "measure_item":"Lights",
            "status":_currentLights
          },
          {
            "measure_item":"Seecurity Man",
            "status":_currentSecurityMan
          }
        ]
    );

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
        // "number_circuit_supervisor_visits":3,
        // "number_inserts":5,
        "security_data_object":security_data_object
      };



      var res =
      await dio.post("$BASE_URL/security", data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {

        await alertDialog(context, 'Security Created Successfully');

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
              title: const Text('SECURITY', style: TextStyle(color: Color(0xff000000), fontSize: 18,fontWeight: FontWeight.w400),),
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
                                              child: Text('Security',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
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
                                          child: Text('Gated',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentGated,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentGated = val),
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
                                          child: Text('Walled/Fenced',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentWalled,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentWalled = val),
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
                                          child: Text('Lights',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentLights,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentLights = val),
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
                                          child: Text('Security Man',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentSecurityMan,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentSecurityMan = val),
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
                          // backgroundColor: Color(0xff00c66f),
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