import 'dart:async';
import 'dart:core';
import 'dart:io';
import 'package:dio/dio.dart';
import "package:flutter/material.dart";
import 'package:msrc/menu/menu.dart';
import 'package:msrc/store.dart';

import '../c.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  var _emailController = TextEditingController();
  var _passController = TextEditingController();
  var loading = false;
  var formKey = GlobalKey<FormState>();

  List errorBag = [];

  @override
  void initState() {
    // _initPackageInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
      ),
      home: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg_with_image.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.only(left: 20, right: 20, top: 140),
              child: Column(
                children: [
                  Container(
                    height: 130,
                    width: 190,
                    margin: EdgeInsets.only(bottom: 40),
                    child: Image.asset('assets/images/logo_on_login_300.png'),
                  ),
                  Form(
                    key: formKey,
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 20),
                          child: Padding(
                            padding: EdgeInsets.only(left: 0, right: 0),
                            child: TextFormField(
                              validator: (value) {
                                if (value != null && value.isEmpty) {
                                  return "Email is required";
                                }
                              },
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  enabledBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffffffff)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffffffff)),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffffffff)),
                                  ),
                                  contentPadding:
                                      EdgeInsets.only(bottom: 0, left: 10),
                                  hintText: 'Email Address',
                                  hintStyle: TextStyle(
                                      color: Color(0xffcacacb),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400)),
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 0),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 0, right: 0),
                            child: TextFormField(
                              validator: (value) {
                                if (value != null && value.isEmpty) {
                                  return "Password is required";
                                }
                              },
                              obscureText: true,
                              controller: _passController,
                              keyboardType: TextInputType.visiblePassword,
                              decoration: const InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  enabledBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffffffff)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffffffff)),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffffffff)),
                                  ),
                                  contentPadding:
                                      EdgeInsets.only(bottom: 0, left: 10),
                                  hintText: 'Password',
                                  hintStyle: TextStyle(
                                      color: Color(0xffcacacb),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400)),
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 20, bottom: 20),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              // backgroundColor:Color(0xff375593),
                              minimumSize: Size(double.infinity, 52),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                side:
                                    BorderSide(color: const Color(0xff375593)),
                              ),
                            ),
                            onPressed: login,
                            child: Text(
                              loading ? "logging in..." : "Log in",
                              style: const TextStyle(
                                color: Color(0xffffffff),
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        ...errorBag
                            .map(
                              (e) => ListTile(
                                leading: const Icon(
                                  Icons.fiber_manual_record,
                                  color: Colors.red,
                                  size: 10,
                                ),
                                title: Text(
                                  e,
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            )
                            .toList()
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                  Platform.isWindows
                      ? const Text(
                          "v 12.0.0",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      : Text(
                          "v 0.0.0",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  login() async {
    errorBag.clear();

    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var email = _emailController.text;
    var password = _passController.text;

    var options = Options(headers: {'accept': 'application/json'});

    var body = {"email": email, "password": password};

    // var dio = Store.dioRun();

    var dio = Store.dioRun();

    print("REQUEST URL ${BASE_URL}/login");

    print("REQUEST BODY $body");
    try {
      var res = await dio.post("$BASE_URL/login", data: body, options: options);

      print("-------------${res.data}");

      if (res.data['success']) {
        var token = res.data['data']['token'];

        Store.setToken(token);

        print("-------------${res.data['data']['token']}");

        var headers = {
          "authorization": "Bearer $token",
          "accept": "application/json"
        };

        options = Options(headers: headers);

        //fetching in parallel

        var resList = await Future.wait([
          dio.get("$BASE_URL/user", options: options),
          dio.get("$BASE_URL/classes", options: options),
          dio.get("$BASE_URL/subjects", options: options),
        ]);

        // var getSubjects = await dio.get("$BASE_URL/classes", options: options);

        print("Hello");

        print("RESLIST ------------${resList} -----RESLIST");
        print("SUBJECTS ------------${resList[2]} -----RESLIST");
        // print("SUBJECT ------ $getSubjects");

        Store.setUserInfo(resList[0].data['data']);
        Store.setSchoolClasses(resList[1].data['data']);
        Store.setSubjects(resList[2].data['data']);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Menu()),
        );
      }
    } catch (e) {
      print("--------${e} 1");
      Navigator.pop(context);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            // errorBag.add(e.message);
            errorBag.add('Make sure you are connected to the internet.');
            loading = false;
          });
          return;
        }

        print("--------${e} 2");

        final responseData = e.response?.data;
        final statusCode = e.response?.statusCode;

        Map? errors;
        if (responseData is Map && responseData['errors'] is Map) {
          errors = responseData['errors'] as Map;
        }

        if (errors == null || errors.isEmpty) {
          String message = "Error: Invalid email or password";

          if (responseData is Map && responseData['message'] is String) {
            message = responseData['message'] as String;
          } else if (statusCode == 500) {
            message =
                "Server error (500). Please try again later or contact support.";
          } else if (statusCode != null) {
            message = "Error $statusCode: ${e.message ?? 'Request failed'}";
          }

          setState(() {
            errorBag.add(message);
            loading = false;
          });

          return;
        }

        if (errors.containsKey("email")) {
          for (String e in errors['email']) {
            errorBag.add(e);
            print(e);
          }
        }
        if (errors.containsKey("password")) {
          for (String e in errors['password']) {
            print(e);
            errorBag.add(e);
          }
        }
      }
    }

    setState(() {
      loading = false;
    });
  }
}
