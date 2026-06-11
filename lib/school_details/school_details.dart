import "package:flutter/material.dart";
import 'package:msrc/models/school.dart';
import 'package:msrc/models/user.dart';
import 'dart:math' as math;

import '../store.dart'; // import this

class SchoolDetails extends StatefulWidget {
  const SchoolDetails({ Key? key}) : super(key: key);

  @override
  _SchoolDetailsState createState() => _SchoolDetailsState();

}

class _SchoolDetailsState extends State<SchoolDetails> {

  late School _school;
  late User _headTeacher;

  var loading = false;
  var formKey = GlobalKey<FormState>();

  List errorBag = [];

  @override
  void initState() {
    init();
    super.initState();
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
              title:  Text(_school.name, style: TextStyle(color: Color(0xff000000), fontSize: 18,fontWeight: FontWeight.w400),),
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
                      child: Column(
                        children: [
                          Container(
                              alignment: Alignment.center,
                              child:Container(
                                height:60,
                                width:60,
                                margin: EdgeInsets.only(top:20),
                                color: Color(0xffffffff),
                                child: Padding(
                                  padding:  EdgeInsets.all(10),
                                  child: Image.asset('assets/images/school43.png'),

                                ),
                              )
                          ),
                          Container(
                              alignment: Alignment.center,
                              child:const Padding(
                                padding: EdgeInsets.only(bottom:30,top:10),
                                child: Text('School details',style: TextStyle(color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.w300,),),
                              )
                          ),
                        ],
                      ),
                    ),
                    Container(

                      margin: EdgeInsets.only(top:30,left:15,right:5,),
                      child: Column(
                        children: [

                          Container(
                            margin: EdgeInsets.only(bottom:30,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Name of Head Teacher',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child: Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text(_headTeacher.fullName,style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Shift',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text('NO',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                            margin: EdgeInsets.only(bottom:30,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('GES Code',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child: Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text(_school.ges_code != null ? _school.ges_code : "N/A",style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Ghanaian Language',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text('N/A',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                            margin: EdgeInsets.only(bottom:30,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Category',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text('N/A',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Address',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text('N/A',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                            margin: EdgeInsets.only(bottom:30,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('School Email',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text('korijhs@gmail.com',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('School Phone No',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text('N/A',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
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
                            margin: EdgeInsets.only(bottom:30,),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:Container(
                                    margin: EdgeInsets.only(right:15),

                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                            child:const Padding(
                                              padding: EdgeInsets.only(bottom:10),
                                              child: Text('Description',style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w700,),),
                                            )
                                        ),
                                        Container(
                                            child: Padding(
                                              padding: EdgeInsets.only(left:0,),
                                              child: Text(_school.description,style: TextStyle(color: Color(0xff000000), fontSize: 14, fontWeight: FontWeight.w300,),),
                                            )
                                        ),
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
                )
            )

        )
    );
  }
}