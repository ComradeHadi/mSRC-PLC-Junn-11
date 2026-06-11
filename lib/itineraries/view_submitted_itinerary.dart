import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:msrc/extensions/date_extensions.dart';
import 'package:msrc/models/submitted_itinerary_questions.dart';

import '../c.dart';
import '../models/submitted_itinerary.dart';
import '../store.dart';

class ViewSubmittedItinerary extends StatefulWidget {
  final SubmittedItineraryElement submittedItineraryElement;

  static const routeName = "/fetch-itineraries";

  const ViewSubmittedItinerary({
    Key? key,
    required this.submittedItineraryElement,
  }) : super(key: key);

  @override
  State<ViewSubmittedItinerary> createState() => _ViewSubmittedItineraryState();
}

class _ViewSubmittedItineraryState extends State<ViewSubmittedItinerary> {
  SubmittedItineraryQuestions submittedItineraryQuestions =
      SubmittedItineraryQuestions();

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

  var _loadedItineraries = [];

  fetchItineraries() async {
    setState(() {
      loading = true;
    });

    var token = await Store.getToken();
    var user = await Store.getUser();

    var headers = {
      "authorization": "Bearer $token",
      "accept": "application/json"
    };

    var options = Options(headers: headers);

    var dio = Store.dioRun();
    try {
      var school = await Store.getSchool();

      var res = await dio.get(
          "$BASE_URL/right-to-play/itinerary/${widget.submittedItineraryElement.id}/school/${school.id}",
          options: options);

      if (res.data['success']) {
        submittedItineraryQuestions =
            SubmittedItineraryQuestions.fromJson(res.data);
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
  void didChangeDependencies() {
    // var items =
    //     ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    // _itinerary_title = items['title']!;
    // _id = items['id']!;
    // _type = items['type'];
    //
    // if (_itinerary_title.isNotEmpty) {
    //   debugPrint("ITINERARIES $_itinerary_title");
    // } else {}

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("LOADED ITINERARIES $_loadedItineraries");
    return Scaffold(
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
        title: Text(
          "${widget.submittedItineraryElement.title}",
          style: const TextStyle(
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
          ?  Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: CircularProgressIndicator(),
                  ),
                  SizedBox(height: 10),
                  // Text("Fetching Itinerary")
                ],
              ),
            )
          : SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                  bottom: 10,
                ),
                child: Column(
                  children: [
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                          child: Text(
                            "This itinerary was submitted on ${widget.submittedItineraryElement.updatedAt?.toCustomFormat()}",
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),

                        ...?submittedItineraryQuestions.data?.map((item) {
                          return Container(
                            margin: const EdgeInsets.only(
                              left: 10,
                              right: 10,
                              bottom: 10,
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width * 0.8,
                                  margin: const EdgeInsets.only(
                                      left: 20, right: 20, top: 15, bottom: 2),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.question?.question ?? "",
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(
                                  endIndent: 100,
                                  indent: 100,
                                  thickness: 1,
                                  color: Colors.black12,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width * 0.8,
                                  margin: const EdgeInsets.only(
                                    left: 20,
                                    right: 20,
                                    top: 5,
                                    bottom: 2,
                                  ),
                                  child:
                                  (item.answers is List)&& (item.answers as List).isNotEmpty
                                      ? Column(
                                    children: [
                                      (item.answers is List) ? Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          ...(item.answers as List)
                                              .map((answer) {
                                            return Text(
                                              "User response : ${answer["answer"]}",
                                              style: const TextStyle(
                                                color: Colors.green,
                                                fontSize: 14,
                                              ),
                                            );
                                          })
                                        ],
                                      )
                                          : Text(
                                        "User response : ${item.answers["answer"]}",
                                        style: const TextStyle(
                                          color: Colors.green,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ) :const SizedBox.shrink(),

                                )
                              ],
                            ),
                          );
                        })
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
