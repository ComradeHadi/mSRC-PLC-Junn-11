import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:msrc/extensions/date_extensions.dart';
import 'package:msrc/extensions/general_extensions.dart';
import 'package:msrc/itineraries/submit_itinerary.dart';
import 'package:msrc/models/itineraries_due.dart';

import '../c.dart';
import '../store.dart';

class FetchItinerariesDue extends StatefulWidget {
  final ItinerariesDue itinerariesDue;
  final String code;

  const FetchItinerariesDue(
      {Key? key, required this.itinerariesDue, required this.code})
      : super(key: key);

  @override
  State<FetchItinerariesDue> createState() => _FetchItinerariesDueState();
}

class _FetchItinerariesDueState extends State<FetchItinerariesDue> {
  List<Datum>? _itineraries = [];
  ItinerariesDue itinerariesDue = ItinerariesDue();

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

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }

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
          "$BASE_URL/right-to-play/itineraries/due?target=school_output&submission_code=${widget.code}",
          options: options);

      if (res.data["success"]) {
        itinerariesDue = ItinerariesDue.fromJson(res.data);
        setState(() {
          _itineraries = itinerariesDue.data;
        });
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
            'Additional Information',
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
                    // SizedBox(height: MediaQuery.of(context).size.height * 0),
                    const Center(
                      child: const CircularProgressIndicator(),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              )
            : _itineraries?.isEmpty == true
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Below is the itinerary for the code you entered.",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "Please tap on the itinerary name to begin.",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ...?_itineraries?.map((item) {
                            return InkWell(
                              onTap: () async {
                                var reload = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (ctx) => SubmitItinerary(
                                      itineraryId: item.id.toString(),
                                      type: item.type ?? "",
                                      title: item.title ?? "",
                                      submissionCode: item.submissionCode ?? "",
                                    ),
                                  ),
                                );

                                if (reload == "reload") {
                                  fetchItineraries();
                                }
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title ?? "",
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: Colors.black.withOpacity(0.9),
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const Divider(
                                      endIndent: 250,
                                      color: Colors.grey,
                                    ),
                                    Container(
                                      alignment: Alignment.centerLeft,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.only(
                                              bottom: 5,
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: "Start date : ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                    "${item.fromDate?.toCustomFormat()}",
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.only(
                                              bottom: 5,
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: "End date : ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        "${item.untilDate?.toCustomFormat()}",
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.only(
                                              bottom: 5,
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: "Year : ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                    "${item.year}",
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.only(
                                              bottom: 5,
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: "Submission code : ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                    "${item.submissionCode}",
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.only(
                                              bottom: 5,
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: "Target : ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                    "${item.target?.customToString()}",
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.only(
                                              bottom: 5,
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: "Itinerary type : ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                    "${item.type?.capitalizeFirst()}",
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
      ),
    );
  }
}
