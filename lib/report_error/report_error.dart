import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";

import '../c.dart';
import '../store.dart';

class ReportError extends StatefulWidget {
  const ReportError({Key? key}) : super(key: key);

  @override
  _ReportErrorState createState() => _ReportErrorState();
}

class _ReportErrorState extends State<ReportError> {
  var loading = false;
  var errorBag = [];

  final description = TextEditingController();
  final title = TextEditingController();

  final application_sections = [
    'School Report Card',
    'School Visit',
    'School Review'
  ];
  String? _currentApplicationSection = "School Report Card";

  @override
  void dispose() {
    // Clean up the controller when the widget is removed from the
    // widget tree.
    description.dispose();
    title.dispose();
    super.dispose();
  }

  _submit() async {
    errorBag.clear();
    //
    //   if ( !formKey.currentState!.validate()) {
    //     return;
    //   }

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

    if (title.text.isEmpty && description.text.isEmpty) {
      return;
    }

    var report_error_data_object = {
      "title": title.text,
      "description": description.text
    };

    var body = {"report_error_data_object": report_error_data_object};

    print("DATA REPORT ERROR ---------- $report_error_data_object");

    var dio = Store.dioRun();
    try {
      print(
          "SELECTION : $_currentApplicationSection --- TITLE : ${title.text}  ---- DESCRIPTION : ${description.text}");
      // var res = await dio.post("$BASE_URL/report_error/data",
      //     data: body, options: options);
      // Navigator.pop(context);
      //
      // if (res.data['success']) {
      //   await alertDialog(context, 'Error Report Sent successfully');
      //
      //   Navigator.pop(context);
      // }
    } catch (e) {
      print("ERROR");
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
            'Report Error',
            style: TextStyle(
                color: Color(0xff3e3956),
                fontSize: 20,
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
                margin: const EdgeInsets.only(
                  left: 5,
                  right: 5,
                ),
                child: Column(
                  children: [
                    Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(right: 15),
                          child: Container(
                              alignment: Alignment.topLeft,
                              child: const Padding(
                                padding: EdgeInsets.only(
                                  left: 10,
                                  right: 10,
                                  top: 25,
                                ),
                                child: Text(
                                  'Section of Application',
                                  style: TextStyle(
                                    color: Color(0xff0a5b9a),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              )),
                        ),
                        Container(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: DropdownButtonFormField<String>(
                              hint: Text('School Report Card'),
                              value: _currentApplicationSection,
                              items: application_sections
                                  .map((application_section) {
                                return DropdownMenuItem(
                                  value: application_section,
                                  child: Text(
                                    '$application_section',
                                    style: TextStyle(
                                      color: Color(0xff000000),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) => setState(
                                  () => _currentApplicationSection = val),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 5),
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
                              top: 15,
                              bottom: 10,
                            ),
                            child: Text(
                              'Error Title',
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
                          child: Padding(
                            padding: EdgeInsets.only(left: 0),
                            child: TextFormField(
                              keyboardType: TextInputType.text,
                              controller: title,
                              textAlign: TextAlign.left,
                              decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xff0a5b9a)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xff0a5b9a)),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xff0a5b9a)),
                                  ),
                                  hintText: 'Short title of the error',
                                  hintStyle: TextStyle(
                                      color: Color(0xffc8ccd0),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 15),
                      child: Container(
                          alignment: Alignment.topLeft,
                          child: const Padding(
                            padding: EdgeInsets.only(
                              left: 5,
                              right: 10,
                              top: 15,
                              bottom: 10,
                            ),
                            child: Text(
                              'Report Description',
                              style: TextStyle(
                                color: Color(0xff0a5b9a),
                                fontSize: 16,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          )),
                    ),
                    Container(
                      margin: EdgeInsets.only(right: 15, left: 5),
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: Container(
                          child: Padding(
                            padding: EdgeInsets.only(left: 0),
                            child: TextField(
                              keyboardType: TextInputType.text,
                              controller: description,
                              maxLines: null,
                              textAlign: TextAlign.left,
                              decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xff0a5b9a)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xff0a5b9a)),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xff0a5b9a)),
                                  ),
                                  hintText:
                                      'Please describe the errror with as much details as possible',
                                  hintStyle: TextStyle(
                                      color: Color(0xffc8ccd0),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin:
                    EdgeInsets.only(top: 40, bottom: 20, left: 20, right: 20),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    // backgroundColor:Color(0xff00c66f),
                    minimumSize: Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                      side: BorderSide(color: Color(0xff00c66f)),
                    ),
                  ),
                  onPressed: _submit,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 8, right: 8, bottom: 8, left: 70),
                        child: Text(
                          'Report Error',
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
            ],
          ),
        ),
      ),
    );
  }
}
