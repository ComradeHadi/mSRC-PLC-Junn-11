import "package:flutter/material.dart";
import 'package:msrc/teacher_list/teacher_list.dart';
import 'package:msrc/teacher_registration/teacher_registration.dart';
import 'package:msrc/termly_report/termly_report.dart';
import 'package:msrc/weekly_report/weekly_report.dart';

class Support extends StatefulWidget {
  final List<dynamic> data;

  const Support({ Key? key, required this.data}) : super(key: key);

  @override
  _SupportState createState() => _SupportState();
}

class _SupportState extends State<Support> {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
        ),
        home: Scaffold(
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
                'SUPPORT SUMMARY',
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
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20,bottom: 10, left: 5, right: 15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:[
                          Container(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text('SUPPORT',style: TextStyle(color:Color(0xff000000),fontSize: 20,fontWeight: FontWeight.w500),),
                            )
                          ),

                          Container(
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('School:',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('KORI JUNIOR HIGH SCHOOL',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                ],
                              )
                          ),

                          Container(
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('Term:',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('1st Term',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                ],
                              )
                          ),
                          Container(
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('Year:',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('2014/2015',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                ],
                              )
                          ),

                          Container(
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('Submitted By:',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('Head Teacher',style: TextStyle(color:Color(0xff000000),fontSize: 17,fontWeight: FontWeight.normal),),
                                  ),
                                ],
                              )
                          ),

                          Container(
                            margin: EdgeInsets.only(top:10),
                            color: Color(0xffff0000),
                            child: Container(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 10,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    'No data submitted under 1st Term 2014/2015',
                                    style: TextStyle(
                                      color: Color(0xffffffff),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                )),
                          ),

                          Container(
                            margin: EdgeInsets.only(top:10),
                            child: Container(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: 10,
                                    right: 10,
                                    top: 10,
                                    bottom: 10,
                                  ),
                                  child: Text(
                                    "Sorry we couldn't find any data submitted for the selected parameters",
                                    style: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 15,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                )),
                          ),

                        ]

                      ),

                    ),
                  ),


                ],
              ),
            )
        )
    );
  }
}