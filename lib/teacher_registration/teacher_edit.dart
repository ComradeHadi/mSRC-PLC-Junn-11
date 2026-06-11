import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/models/school_class.dart';
import 'package:msrc/models/subject.dart';
import 'package:msrc/models/teacher.dart';
import 'dart:math' as math;
import 'package:multiselect/multiselect.dart';

import '../c.dart';
import '../store.dart'; // import this

enum SingingCharacter { male, female }

class EditTeacher extends StatefulWidget {
  final Teacher teacher;

  const EditTeacher(this.teacher, {Key? key}) : super(key: key);

  @override
  _EditTeacherState createState() => _EditTeacherState();
}

class _EditTeacherState extends State<EditTeacher> {
  SingingCharacter? _character = null;
  final categories = [
    'Professional',
    'Pupil Teacher',
    'National Service',
    'Volunteer',
    'GYEEDA',
    'Student Teacher'
  ];
  String? _currentCategories = null;

  final levels = ['KG', 'Primary', 'JHS', 'Administration'];
  String? _currentLevels = null;

  final qualifications = [
    'Cert A',
    'Diploma',
    'Degree',
    'Post Graduate Certificate',
    'Masters Degree',
    'Others'
  ];
  String? _currentQualifications = null;

  final academics = [
    'MSLC',
    'BECE',
    'GCE O Level',
    'SSSCE',
    'WASSCE',
    'GCE A Level',
    'Diploma',
    'Degree',
    'Post graduate Certificate',
    'Post Graduate Diploma',
    'Masters Degree',
    'Others'
  ];

  static const Map<String, String> status = {
    'active': 'active',
    'sick_leave': 'sick leave',
    'maternity_leave': 'maternity leave',
    'other': 'other'
  };

  String? _currentStatus = null;

  String? _currentAcademics = null;

  final ranks = [
    'Director I',
    'Director II',
    'Deputy Director',
    'Assistant Director I',
    'Assitant Director II',
    'Principal Superintendent',
    'Senior Superintendent I',
    'Senior Superintendent II',
    'Superintendent I',
    'Superintendent II',
    'Pupil Teacher',
    'Not Ranked',
    'Others'
  ];
  String? _currentRanks = null;

  String _school_name = '';
  List<SchoolClass> _classes = [];
  List<Subject> _subjects = [];

  List<String> _selectedClasses = [];
  List<String> _selectedKGClasses = [];
  List<String> _selectedPrimaryClasses = [];
  List<String> _selectedSubjects = [];

  List<String> _subjectsOption = [];
  List<String> _classesOption = [];

  int _current_school_id = -1;
  var _lastNameController = TextEditingController();
  var _firstNameController = TextEditingController();
  var _classController = TextEditingController();
  var _statusController = TextEditingController();
  var _staffNumberController = TextEditingController();
  var _yearPostedController = TextEditingController();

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
    var subjects = await Store.getSubjects();
    var classes = await Store.getSchoolClasses();
    classes.sort((a, b) => a.id.compareTo(b.id));

    _firstNameController.text = widget.teacher.first_name ?? "";
    _lastNameController.text = widget.teacher.last_name ?? "";
    _staffNumberController.text = widget.teacher.staff_number ?? "";
    _statusController.text = widget.teacher.status ?? "";
    _yearPostedController.text = widget.teacher.year_posted_to_school ?? "";
    _currentRanks = widget.teacher.rank;
    _currentStatus = widget.teacher.status;
    _currentAcademics = widget.teacher.academic_qualification;
    _currentQualifications = widget.teacher.professional_qualification;
    _currentLevels = widget.teacher.qualification;

    _character = widget.teacher.gender == 'female'
        ? SingingCharacter.female
        : SingingCharacter.male;

    setState(() {
      _school_name = school.name;
      _current_school_id = school.id;

      _classes = classes;
      _subjects = subjects;

      _subjectsOption = subjects.map((e) => e.name).toList();
      _classesOption = classes.map((e) => e.name).toList();
    });
  }

  fetchTeacher() async {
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
        print("TEACHER DATA ${res.data['data']}");

        Store.setTeachers(res.data['data']);
      }
    } catch (e) {
      Navigator.pop(context);
      if (e is DioError) {
        if (e.response == null) {
          return;
        }

        print(e.response);
        errorBag.add(e.response);
        String errorMessage = e.response?.data['message'];

        print(e.response?.data['message']);

        alertDialog(context, errorMessage, status: 'Error');
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    print("PASSED IN TEACHER ${widget.teacher.qualification}");

    return MaterialApp(
      debugShowCheckedModeBanner: false,theme: ThemeData(
    useMaterial3: false,),      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xfff1f1f1),
          elevation: 0,
          leading: Builder(
            builder: (BuildContext context) {
              return Container(
                height: 45,
                width: 45,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image.asset('assets/images/app_icon.png'),
                ),
              );
            },
          ),
          title: const Text(
            'EDIT TEACHER',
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
          child: Form(
            key: formKey,
            child: Column(
              children: <Widget>[
                Container(
                  color: const Color(0xff0a5b9a),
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
                  margin: const EdgeInsets.only(bottom: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Last Name',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            height: 45,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextFormField(
                                controller: _firstNameController,
                                keyboardType: TextInputType.text,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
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
                                    hintText: 'Surname Only',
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
                  margin: const EdgeInsets.only(
                    bottom: 5,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                              'First Name and Other Names',
                              style: TextStyle(
                                color: Color(0xff0a5b9a),
                                fontSize: 16,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            height: 45,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextFormField(
                                controller: _lastNameController,
                                keyboardType: TextInputType.text,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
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
                                    hintText: 'Eg. Daniel Kwodjo',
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
                  margin: const EdgeInsets.only(
                    bottom: 5,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Gender',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 0),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Column(
                            children: <Widget>[
                              Container(
                                child: ListTile(
                                  title: const Text('Male'),
                                  leading: Radio<SingingCharacter>(
                                    value: SingingCharacter.male,
                                    groupValue: _character,
                                    onChanged: (SingingCharacter? value) {
                                      setState(() {
                                        _character = value;
                                      });
                                    },
                                  ),
                                ),
                              ),
                              Container(
                                child: ListTile(
                                  title: const Text('Female'),
                                  leading: Radio<SingingCharacter>(
                                    value: SingingCharacter.female,
                                    groupValue: _character,
                                    onChanged: (SingingCharacter? value) {
                                      setState(() {
                                        _character = value;
                                      });
                                    },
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

                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Level Taught',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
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
                              child: DropdownButtonFormField<String>(
                                hint: const Text('Select Level'),
                                value: _currentLevels,
                                items: levels.map((level) {
                                  return DropdownMenuItem(
                                    value: level,
                                    child: Text(
                                      '$level',
                                      style: const TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) => {
                                  setState(() => {
                                    _currentLevels = val,
                                  }),
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                //Here
                _buildLevel(_currentLevels),
                
                Container(
                  margin: const EdgeInsets.only(bottom: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Staff Number',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            height: 45,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextFormField(
                                controller: _staffNumberController,
                                keyboardType: TextInputType.text,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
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
                                    hintText: 'Eg. 1045736',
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
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Rank',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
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
                              child: DropdownButtonFormField<String>(
                                hint: const Text('Select Rank'),
                                value: _currentRanks,
                                items: ranks.map((rank) {
                                  return DropdownMenuItem(
                                    value: rank,
                                    child: Text(
                                      '$rank',
                                      style: const TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) =>
                                    setState(() => _currentRanks = val),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Qualification (Academic)',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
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
                              child: DropdownButtonFormField<String>(
                                hint: const Text('Select Academic Qualification'),
                                value: _currentAcademics,
                                items: academics.map((academic) {
                                  return DropdownMenuItem(
                                    value: academic,
                                    child: Text(
                                      '$academic',
                                      style: const TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) =>
                                    setState(() => _currentAcademics = val),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Qualification (Professional)',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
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
                              child: DropdownButtonFormField<String>(
                                hint: const Text('Select Professional Qualification'),
                                value: _currentQualifications,
                                items: qualifications.map((qualification) {
                                  return DropdownMenuItem(
                                    value: qualification,
                                    child: Text(
                                      '$qualification',
                                      style: const TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) => setState(
                                    () => _currentQualifications = val),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Year Posted to School',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
                        child: Container(
                          alignment: Alignment.topLeft,
                          child: Container(
                            height: 45,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 0),
                              child: TextFormField(
                                initialValue: widget.teacher.year_posted_to_school,
                                controller: _yearPostedController,
                                keyboardType: TextInputType.text,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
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
                                    hintText: 'Eg. 2021',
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
                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 15),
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
                                'Status',
                                style: TextStyle(
                                  color: Color(0xff0a5b9a),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10, left: 10),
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
                              child: DropdownButton<String>(
                                items: status
                                    .map((description, value) {
                                      return MapEntry(
                                          description,
                                          DropdownMenuItem<String>(
                                            value: description,
                                            child: Text(value),
                                          ));
                                    })
                                    .values
                                    .toList(),
                                value: _currentStatus,
                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    setState(() {
                                      _currentStatus = newValue;
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left:16,top: 40, right: 16, bottom: 40),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      // backgroundColor:const Color(0xff00c66f),
                      minimumSize: Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        side: const BorderSide(color: Color(0xff00c66f)),
                      ),
                    ),
                    onPressed: submit,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(
                              top: 8, right: 8, bottom: 8, left: 30),
                          child: Text(
                            'Edit Teacher',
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
                          child: const Icon(
                            Icons.reply,
                            color: Color(0xffffffff),
                            size: 30.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLevel(value) {
    print(value);

    if (value == 'JHS') {
      setState(() {
        _selectedKGClasses = [];
        _classesOption = [];
        _selectedPrimaryClasses=[];
      });



      return Container(
        margin: const EdgeInsets.only(
          bottom: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 15),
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
                      'choose Subjects',
                      style: TextStyle(
                        color: Color(0xff0a5b9a),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
            ),
            Container(
              margin: const EdgeInsets.only(right: 10, left: 10),
              child: Container(
                alignment: Alignment.topLeft,
                child: Container(
                  height: 45,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: DropDownMultiSelect(
                      onChanged: (List<String> x) {
                        setState(() {
                          _selectedSubjects = x;
                        });
                      },
                      options: _subjectsOption,
                      selectedValues: _selectedSubjects,
                      whenEmpty: 'Select Subjects',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else if (value == 'KG') {
      setState(() {
        _selectedSubjects = [];
        _selectedPrimaryClasses = [];
        _classesOption =[];
      });

      _classesOption = _classes
          .where((cls) => cls.name.startsWith('KG'))
          .map((e) => e.name)
          .toList();

      return Container(
        margin: const EdgeInsets.only(
          bottom: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 15),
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
                      'choose Grades',
                      style: TextStyle(
                        color: Color(0xff0a5b9a),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
            ),
            Container(
              margin: const EdgeInsets.only(right: 10, left: 10),
              child: Container(
                alignment: Alignment.topLeft,
                child: Container(
                  height: 45,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: DropDownMultiSelect(
                      onChanged: (List<String> x) {
                        setState(() {
                          _selectedClasses = x;
                        });
                      },
                      options: _classesOption,
                      selectedValues: _selectedKGClasses,
                      whenEmpty: 'Select Grades',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else if (value == 'Primary') {
      setState(() {
        _selectedSubjects = [];
        _selectedKGClasses=[];
      });

      _classesOption = _classes
          .where((cls) =>
      cls.name.startsWith('B1') ||
          cls.name.endsWith("B2") ||
          cls.name.endsWith("B3") ||
          cls.name.endsWith("B4") ||
          cls.name.endsWith("B5") ||
          cls.name.endsWith("B6"))
          .map((e) => e.name)
          .toList();

      return Container(
        margin: const EdgeInsets.only(
          bottom: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 15),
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
                      'choose Grades',
                      style: TextStyle(
                        color: Color(0xff0a5b9a),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  )),
            ),
            Container(
              margin: const EdgeInsets.only(right: 10, left: 10),
              child: Container(
                alignment: Alignment.topLeft,
                child: Container(
                  height: 45,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: DropDownMultiSelect(
                      onChanged: (List<String> x) {
                        setState(() {
                          _selectedClasses = x;
                        });
                      },
                      options: _classesOption,
                      selectedValues: _selectedPrimaryClasses,
                      whenEmpty: 'Select Grades',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      // _subjectsOption = [];
      // _classesOption = [];

      return const SizedBox.shrink();
    }
  }

  submit() async {
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    print("------------------submiting------------");

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var lastName = _lastNameController.text;
    var firstName = _firstNameController.text;
    var staffNumber = _staffNumberController.text;

    var token = await Store.getToken();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var subjects = _subjects.where((cls) => _selectedSubjects.contains(cls.name)).map((e) => e.id).toList();
    // var grades = _classes.where((cls) => _selectedKGClasses.contains(cls.name)).map((e) => e.id).toList();
    //
    //   print(_subjectsOption);
    var grades;
    if( _currentLevels == 'Primary'){
      grades = _classes.where((cls) => _selectedPrimaryClasses.contains(cls.name)).map((e) => e.id).toList();
    }else if(_currentLevels == 'KG'){
      grades = _classes.where((cls) => _selectedKGClasses.contains(cls.name)).map((e) => e.id).toList();
    }

      print(_selectedSubjects);
      print(_selectedPrimaryClasses);
      print(_selectedKGClasses);

    print("------------------$firstName---------------------1");

    var body = {
      "first_name": lastName,
      "last_name": firstName,
      "gender": _character.toString().split('.').last,
      "staff_number": staffNumber,
      "academic_qualification": _currentAcademics,
      "professional_qualification": _currentQualifications,
      "status": _currentStatus,
      "qualification": _currentLevels,
      "subjects": subjects,
      "classes": grades,
      // "subjects":subjects,
      "rank": _currentRanks,
      "current_school_id": _current_school_id,
      "year_posted_to_school": _yearPostedController.text,
      // "status": "study_leave",
      // "email": null,
      // "phone_number": null,
      "birth_date": null,
      "avatar": null
    };

    print("BODY $body");

    var dio = Store.dioRun();
    try {
      var res = await dio.post("$BASE_URL/teacher/${widget.teacher.id}",
          data: body, options: options);
      Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'teacher updated successfully');

        print("------------------$firstName---------------------2");
        print("---DATA---------------$res.data---------------------2");

        // fetchTeacher();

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

        print("------------------$firstName---------------------3");
        print(e.response);
        errorBag.add(e.response);
        alertDialog(context, errorBag.toString(), status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }
}
