import 'dart:math' as math;

import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/set_term_details/set_term_details.dart';

import '../c.dart';
import '../store.dart'; // import this

class Grant extends StatefulWidget {
  const Grant({Key? key}) : super(key: key);

  @override
  _GrantState createState() => _GrantState();
}

class _GrantState extends State<Grant> {
  final grant = ['Learning Grant', 'Capitation', 'Others'];
  String? _currentGrants = 'Learning Grant';

  final day = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '10',
    '11',
    '12',
    '13',
    '14',
    '15',
    '16',
    '17',
    '18',
    '19',
    '20',
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
    '28',
    '29',
    '30',
    '31'
  ];
  String? _currentDays = '1';

  final month = [
    'Jan',
    'Feb',
    'March',
    'April',
    'May',
    'June',
    'July',
    'Aug',
    'Sept',
    'October',
    'Nov',
    'Dec'
  ];
  String? _currentMonths = 'Jan';

  final year = [
    '2014',
    '2015',
    '2016',
    '2017',
    '2018',
    '2019',
    '2020',
    '2021',
    '2022',
    '2023',
    '2024'
  ];
  String? _currentYears = '2014';

  bool _value = false;
  String val = "";

  String _school_name = '';
  String _current_term = '';
  String _current_semester = '';
  String _current_year = '';
  String _currentSemesterSessionDays = '';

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

    if (termDetail['year'] == null) {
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

  Widget getHeader() {
    return Container(
      margin: EdgeInsets.only(
        top: 30,
        left: 15,
        right: 5,
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(
              bottom: 0,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                            child: Padding(
                          padding: EdgeInsets.only(bottom: 30),
                          child: Text(
                            'Term $_current_term',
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
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                            child: Padding(
                          padding: EdgeInsets.only(bottom: 30),
                          child: Text(
                            'Semester $_current_semester',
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
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 15),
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
                  child: Container(
                      alignment: Alignment.topLeft,
                      child: const Padding(
                        padding: EdgeInsets.only(
                          left: 0,
                          right: 0,
                        ),
                        child: Text(
                          'Grant Type',
                          style: TextStyle(
                            color: Color(0xff0a5b9a),
                            fontSize: 16,
                          ),
                        ),
                      )),
                ),
                Container(
                  margin: EdgeInsets.only(right: 10, left: 0),
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: Container(
                      height: 45,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom:
                              BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: DropdownButtonFormField<String>(
                          value: _currentGrants,
                          items: grant.map((grant) {
                            return DropdownMenuItem(
                              value: grant,
                              child: Text(
                                '$grant',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (val) =>
                              setState(() => _currentGrants = val),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: const Padding(
                      padding: EdgeInsets.only(
                          left: 0, right: 0, top: 20, bottom: 10),
                      child: Text(
                        'Amount (GHC)',
                        style: TextStyle(
                          color: Color(0xff0a5b9a),
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(right: 10),
                  child: Container(
                    alignment: Alignment.center,
                    child: Container(
                      height: 45,
                      child: Padding(
                        padding: EdgeInsets.only(left: 0),
                        child: TextFormField(
                          controller: amountController,
                          validator: (value) {
                            if (value != null && value.isEmpty) {
                              return "required";
                            }
                          },
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.left,
                          decoration: const InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xff0a5b9a),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xff0a5b9a),
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xff0a5b9a),
                              ),
                            ),
                            hintText: 'Eg 23',
                            hintStyle: TextStyle(
                              color: Color(0xff000000),
                              fontSize: 15,
                            ),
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
            margin: EdgeInsets.only(
              right: 15,
              top: 10,
              bottom: 15,
            ),
            color: Color(0xffe6e7e9),
            child: Container(
                alignment: Alignment.center,
                child: const Padding(
                  padding: EdgeInsets.only(
                    left: 10,
                    right: 20,
                    top: 15,
                    bottom: 15,
                  ),
                  child: Text(
                    'Tranche',
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )),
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
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: ListTile(
                        title: Text("1"),
                        leading: Radio(
                          value: "1",
                          groupValue: val,
                          onChanged: (value) {
                            setState(() {
                              val = "1";
                            });
                          },
                          activeColor: Color(0xff0a5b9a),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 15),
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: ListTile(
                        title: Text("2"),
                        leading: Radio(
                          value: "2",
                          groupValue: val,
                          onChanged: (value) {
                            setState(() {
                              val = "2";
                            });
                          },
                          activeColor: Color(0xff0a5b9a),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 15),
                    child: Container(
                      alignment: Alignment.topLeft,
                      child: ListTile(
                        title: Text("3"),
                        leading: Radio(
                          value: "3",
                          groupValue: val,
                          onChanged: (value) {
                            setState(() {
                              val = "3";
                            });
                          },
                          activeColor: Color(0xff0a5b9a),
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
    );
  }

  var grants_data_object = [];
  var support_data_object = [];

  void _addEntry() async {
    if (amountController.text.isEmpty || val == "") {
      await alertDialog(context, "All input fields are required");
      return;
    }
    grants_data_object.add({
      "type": _currentGrants,
      "cash_amount": amountController.text,
      "kind": "for spending",
      "tranche": val
    });

    //UI not available
    support_data_object.add({
      "type": _currentGrants,
      "cash_amount": amountController.text,
      "kind": "for spending",
      "notes": val
    });

    setState(() {
      amountController.text = "";
      val = "";
    });

    print(
        'DATA ------------------- $grants_data_object and $support_data_object');
  }

  void submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }
    if (grants_data_object.isEmpty && support_data_object.isEmpty) {
      return;
    }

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
        "term": _current_term,
        "semester": _current_semester,
        "year": _current_year,
        "semester_week_number": _currentSemesterSessionDays,
        "grants_data_object": grants_data_object,
        "support_data_object": support_data_object
      };


      var res = await dio
          .post("$BASE_URL/support/grant", data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'Support Grant Created Successfully');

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
        alertDialog(context, errorBag.toString(), status: 'Error');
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
                'GRANT',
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
                  color: Color(0xff0a5b9a),
                  child: Container(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 15,
                          bottom: 15,
                        ),
                        child: Text(
                          _school_name,
                          style: TextStyle(
                            color: Color(0xffffffff),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      )),
                ),
                getHeader(),
                Container(
                  margin: EdgeInsets.only(
                    left: 15,
                    right: 5,
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                          bottom: 30,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                margin: EdgeInsets.only(right: 16),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    // backgroundColor: Colors.lightBlue,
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
                                margin: EdgeInsets.only(right: 16),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    // backgroundColor: Color(0xff00c66f),
                                    minimumSize: Size(double.infinity, 52),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                      side:
                                          BorderSide(color: Color(0xff00c66f)),
                                    ),
                                  ),
                                  onPressed: submit,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 8,
                                            right: 8,
                                            bottom: 8,
                                            left: 30),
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
              ],
            ))));
  }
}
