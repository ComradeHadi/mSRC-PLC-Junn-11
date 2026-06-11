import 'dart:async';

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/set_term_details/set_term_details.dart';
import 'package:msrc/weekly_report/weekly_report.dart';
import "package:image_picker/image_picker.dart";
import 'dart:math' as math;

import '../c.dart';
import '../store.dart'; // import this

class Sanitation extends StatefulWidget {
  const Sanitation({ Key? key}) : super(key: key);

  @override
  _SanitationState createState() => _SanitationState();

}

class _SanitationState extends State<Sanitation> {

  //For water, quantity should be populated with Well, pipe borne, stream, bore hole
  //Change toilet key

  final ImagePicker _picker = ImagePicker();

  XFile? _imageFile;
  List<XFile>? _imageFileList;


  final availability = ['Available','Not Functioning','Not Available'];

  final _quantity = ['Well','Pipe borne','Stream', 'Bore hole'];

  String? _currentToilet;
  String? _currentUrinal;
  String? _currentWater;
  String? _currentBin;
  String? _currentBucket;
  String? _currentAvailabilities;

  final frequency = ['1','2','3','4'];
  String? _currentFrequencies= '1';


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

  void _selectMultiple(BuildContext context) async {
    final pickedFileList = await _picker.pickMultiImage(
      maxWidth: 500,
      maxHeight: 500,
      imageQuality: 50,
    );

    setState(() {
      _imageFileList = pickedFileList;
    });

    print(pickedFileList);

    Navigator.pop(context);
  }

  FutureOr<void> _showChoiceDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              "CHOOSE OPTION",
              style: TextStyle(color: Colors.blue),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  const Divider(
                    height: 1,
                    color: Colors.blue,
                  ),
                  // ListTile(
                  //   onTap: () {
                  //     // _openGallery(context);
                  //   },
                  //   title: const Text("Gallery"),
                  //   leading: const Icon(
                  //     Icons.account_box,
                  //     color: Colors.blue,
                  //   ),
                  // ),
                  // const Divider(
                  //   height: 1,
                  //   color: Colors.blue,
                  // ),
                  // ListTile(
                  //   onTap: () {
                  //     // _openCamera(context);
                  //   },
                  //   title: const Text("Camera"),
                  //   leading: const Icon(
                  //     Icons.camera,
                  //     color: Colors.blue,
                  //   ),
                  // ),
                  // const Divider(
                  //   height: 1,
                  //   color: Colors.blue,
                  // ),
                  ListTile(
                    onTap: () {
                      _selectMultiple(context);
                    },
                    title: const Text("Select Multiple Images"),
                    leading: const Icon(
                      Icons.camera,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  void submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }


    if (_currentToilet == null ||
        _currentUrinal == null ||
        _currentWater == null ||
        _currentBin == null ||
        _currentBucket == null) {
      await alertDialog(context, "All input fields are required");
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var sanitation_data_object = [];


    sanitation_data_object.addAll(
        [
          {
            "measure_item":"Toilet (Seat/Cubicle)",
            "status":_currentToilet
          },
          {
            "measure_item":"Urinal",
            "status":_currentUrinal
          },
          {
            "measure_item":"Water",
            "status":_currentWater
          },
          {
            "measure_item":"Dustbins",
            "status":_currentBin
          },
          {
            "measure_item":"Veronica Buckets",
            "status":_currentBucket
          }
        ]
    );


    // FormData? formData;
    // var images = [];
    //
    //
    // for (int i = 0; i < _imageFileList!.length; i++) {
    //   images.add((_imageFileList![i]));
    // }
    //
    // print(images[0]);
    //
    //
    //
    // if (images.length > 2) {
    //   await alertDialog(
    //       context, "Images to be uploaded cannot exceed two(2)");
    //   return;
    // }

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
        "sanitation_data_object":sanitation_data_object
      };

      // formData = FormData.fromMap({
      //   "term":_current_term,
      //   "semester":_current_semester,
      //   "year":_current_year,
      //   "semester_week_number":_currentSemesterSessionDays,
      //   "images[]": [
      //     MultipartFile.fromFileSync(images[0].path),
      //     MultipartFile.fromFileSync(images[1].path)
      //   ],
      //   "sanitation_data_object": sanitation_data_object,
      // });



      var res =
      await dio.post("$BASE_URL/sanitation", data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'Sanitation Created Successfully');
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
              title: const Text('SANITATION', style: TextStyle(color: Color(0xff000000), fontSize: 18,fontWeight: FontWeight.w400),),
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
                                              child: Text('Sanitation',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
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

                                // Expanded(
                                //   child:Container(
                                //     margin: EdgeInsets.only(right:15),
                                //
                                //     child: Column(
                                //       mainAxisAlignment: MainAxisAlignment.center,
                                //       crossAxisAlignment: CrossAxisAlignment.center,
                                //       children: [
                                //         Container(
                                //             child:const Padding(
                                //               padding: EdgeInsets.only(bottom:10),
                                //               child: Text('Freq',style: TextStyle(color: Color(0xff000000), fontSize: 12, fontWeight: FontWeight.w300,),),
                                //             )
                                //         ),
                                //
                                //       ],
                                //     ),
                                //   ),
                                //
                                //
                                // ),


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
                                          child: Text('Toilet (Seat/Cubicle)',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentToilet,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentToilet = val),
                                          ),


                                        ),
                                      ),
                                    ),
                                  ),


                                ),
                                // Expanded(
                                  // child:Container(
                                  //   margin: EdgeInsets.only(right:15),
                                  //
                                  //   child: Container(
                                  //     alignment: Alignment.topLeft,
                                  //     child:  Container(
                                  //       height:45,
                                  //       decoration: const BoxDecoration(
                                  //         border: Border(
                                  //           bottom: BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                                  //         ),
                                  //       ),
                                  //       child:Padding(
                                  //         padding: const EdgeInsets.all(0),
                                  //         child: DropdownButtonFormField<String>(
                                  //
                                  //           value: _currentFrequencies,
                                  //           items: frequency.map((frequency) {
                                  //             return DropdownMenuItem(
                                  //               value: frequency,
                                  //               child: Text('$frequency',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                  //             );
                                  //           }).toList(),
                                  //           onChanged: (val) => setState(() => _currentFrequencies = val),
                                  //         ),
                                  //
                                  //
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),


                                // ),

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
                                          child: Text('Urinal',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentUrinal,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentUrinal = val),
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
                                          child: Text('Water',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentWater,
                                            items: _quantity.map((quantity) {
                                              return DropdownMenuItem(
                                                value: quantity,
                                                child: Text('$quantity',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentWater = val),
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
                                          child: Text('Dust Bins',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentBin,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentBin = val),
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
                                          child: Text('Veronica Buckets',style: TextStyle(color: Color(0xffffffff),fontStyle: FontStyle.italic, fontSize: 14, fontWeight: FontWeight.w300,),),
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

                                            value: _currentBucket,
                                            items: availability.map((availability) {
                                              return DropdownMenuItem(
                                                value: availability,
                                                child: Text('$availability',style: TextStyle(color: Color(0xff000000), fontSize: 16, fontWeight: FontWeight.w400,),),
                                              );
                                            }).toList(),
                                            onChanged: (val) => setState(() => _currentBucket = val),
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
                  ],
                )
            )

        )
    );
  }
}