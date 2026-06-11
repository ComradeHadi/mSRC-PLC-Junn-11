import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:msrc/itineraries/fetch_itineraries_due.dart';
import 'package:msrc/itineraries/view_submitted_itinerary.dart';
import 'package:msrc/models/itineraries_due.dart';
import 'package:msrc/models/submitted_itinerary.dart';

import '../c.dart';
import '../store.dart';

class FetchSubmittedItineraries extends StatefulWidget {
  const FetchSubmittedItineraries({Key? key}) : super(key: key);

  @override
  State<FetchSubmittedItineraries> createState() =>
      _FetchSubmittedItinerariesState();
}

class _FetchSubmittedItinerariesState extends State<FetchSubmittedItineraries> {
  final _codeController = TextEditingController();

  @override
  void initState() {
    setState(() {
      Store.itineraries = [];
    });
    fetchItineraries();
    super.initState();
  }

  var loading = false;
  List errorBag = [];
  SubmittedItinerary submittedItinerary = SubmittedItinerary();
  ItinerariesDue itinerariesDue = ItinerariesDue();

  fetchItineraries() async {
    setState(() {
      loading = true;
    });

    var token = await Store.getToken();
    var user = await Store.getUser();
    var school = await Store.getSchool();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();
    try {
      var res = await dio.get(
          "$BASE_URL/right-to-play/school/${school.id}/itinerary/submissions",
          options: options);

      if (res.data["success"]) {
        submittedItinerary = SubmittedItinerary.fromJson(res.data);
      }
    } catch (e) {
      print(e);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        errorBag.add(e.response?.data["message"]);
        String errorMessage = e.response?.data['message'];

        print(e.response?.data['message']);

        if (mounted) alertDialog(context, errorMessage, status: 'Error');
      }
    }

    setState(() {
      loading = false;
    });
  }

  void _submitCode(String code) async {
    var token = await Store.getToken();
    var user = await Store.getUser();
    var school = await Store.getSchool();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();

    if (mounted) showLoaderDialog(context);

    try {
      var res = await dio.get(
          "$BASE_URL/right-to-play/itineraries/due?target=school_output&submission_code=${code.trim()}",
          options: options);

      if (res.data["success"]) {
        itinerariesDue = ItinerariesDue.fromJson(res.data);
      }

      if (itinerariesDue.data?.isNotEmpty == true) {
        if (mounted) {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (ctx) => FetchItinerariesDue(
                  itinerariesDue: itinerariesDue, code: code),
            ),
          ).then((value) {
            Navigator.pop(context);
          });
        }
        // if (mounted) Navigator.pop(context);
      } else {
        if (mounted) {
          alertDialog(context, "No new itinerary to submit", status: 'Notice');
        }
      }
    } catch (e) {
      print(e);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
          });
          return;
        }

        errorBag.add(e.response?.data["message"]);
        String errorMessage = e.response?.data['message'];

        print(e.response?.data['message']);
        Navigator.pop(context);

        if (mounted) alertDialog(context, errorMessage, status: 'Error');
      }
    }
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
            'Additional information',
            style: TextStyle(
              color: Color(0xff000000),
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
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
                  value: 0,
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
                ),
              ],
            ),
          ],
        ),
        body: loading
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0),
                    const Center(
                      child: CircularProgressIndicator(),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              )
            : submittedItinerary.data?.submittedItineraries?.isEmpty == true
                ? Center(
                    child: Text(
                      errorBag.isNotEmpty == true
                          ? errorBag.first.toString()
                          : "No itineraries found",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            child: const Text(
                              "Additional Information required for your school to submit based on specified dates and itineraries. If you already have an itinerary please tap on the green button below.",
                              style: TextStyle(
                                fontSize: 15,
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(
                              top: 20,
                              bottom: 20,
                            ),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                // backgroundColor: const Color(0xff00c66f),
                                minimumSize: Size(double.infinity, 52),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                  side: const BorderSide(
                                      color: Color(0xff00c66f)),
                                ),
                              ),
                              onPressed: () {
                                showDialog(
                                    context: context,
                                    builder: (ctx) {
                                      return _buildSubmissionCodeTextFieldDialog();
                                    });
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(
                                        top: 8, right: 8, bottom: 8, left: 10),
                                    child: Text(
                                      'Enter Code For New Itinerary',
                                      style: TextStyle(
                                        color: Color(0xffffffff),
                                        fontSize: 17,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  Transform(
                                    alignment: Alignment.center,
                                    transform: Matrix4.rotationY(math.pi),
                                    child: const Icon(
                                      Icons.add,
                                      color: Color(0xffffffff),
                                      size: 30.0,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Below is a list of previously submitted itineraries",
                            style: TextStyle(
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.start,
                          ),
                          const SizedBox(height: 10),
                          ...?submittedItinerary.data?.submittedItineraries
                              ?.map((submittedItinerary) {
                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    // //TODO: show submitted itinerary
                                    // Navigator.of(context).pushNamed(
                                    //     ViewSubmittedItinerary.routeName,
                                    //     arguments: submittedItinerary);
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(builder: (ctx) {
                                      return ViewSubmittedItinerary(
                                        submittedItineraryElement:
                                            submittedItinerary,
                                      );
                                    }));
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 10),
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    child: Text(
                                      submittedItinerary.title ?? "",
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ]),
                      ),
                    ),
                  ),
      ),
    );
  }

  Widget _buildSubmissionCodeTextFieldDialog() {
    return AlertDialog(
      title: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Container(
          alignment: Alignment.topLeft,
          child: const Text(
            'Submission Code',
            style: TextStyle(
              color: Color(0xff0a5b9a),
              fontSize: 16,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 0),
              child: TextField(
                keyboardType: TextInputType.text,
                controller: _codeController,
                maxLines: null,
                textAlign: TextAlign.left,
                decoration: const InputDecoration(
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff0a5b9a)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff0a5b9a)),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff0a5b9a)),
                  ),
                  hintText: 'Enter Submission Code Here',
                  hintStyle: TextStyle(
                      color: Color(0xffc8ccd0),
                      fontSize: 16,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 15),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                // backgroundColor: const Color(0xff00c66f),
                minimumSize: Size(double.infinity, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  side: const BorderSide(color: Color(0xff00c66f)),
                ),
              ),
              onPressed: () {
                //submit code
                _submitCode(_codeController.text);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Padding(
                    padding:
                        EdgeInsets.only(top: 8, right: 8, bottom: 8, left: 50),
                    child: Text(
                      'Submit Code',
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
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
