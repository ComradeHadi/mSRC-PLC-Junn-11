import "package:flutter/material.dart";

class GrantSummary extends StatefulWidget {
  final List<dynamic> data;

  const GrantSummary({Key? key, required this.data}) : super(key: key);

  @override
  _GrantSummaryState createState() => _GrantSummaryState();
}

class _GrantSummaryState extends State<GrantSummary> {
  String val = "";

  String _school_name = '';
  String _current_term = '';
  String _current_semester = '';
  String _current_year = '';

  @override
  void initState() {
    super.initState();
  }

  Widget getHeader(String term, int semester, String year) {
    print("---------GRANT DATA ${widget.data}----");

    return Container(
      margin: const EdgeInsets.only(
        top: 30,
        left: 15,
        right: 5,
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(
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
                              'Term : ${term.toString()}',
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        ),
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
                            'Semester : $semester',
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
                            " Year :$year",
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
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
        body: widget.data.isEmpty
            ? Column(
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 20, bottom: 10, left: 5, right: 15),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'GRANT',
                                style: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                              ),
                            )),
                            Container(
                                child: Row(
                              children: const [
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'School:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'KORI JUNIOR HIGH SCHOOL',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            Container(
                                child: Row(
                              children: const [
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'Term:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    '1st Term',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            Container(
                                child: Row(
                              children: const [
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'Year:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    '2014/2015',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                            Container(
                                child: Row(
                              children: const [
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'Submitted By:',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'Head Teacher',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                          ]),
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  Container(
                    child: Expanded(
                      child: ListView.builder(
                        itemCount: widget.data.length,
                        itemBuilder: (ctx, i) => Container(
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
                                      "",
                                      style: TextStyle(
                                        color: Color(0xffffffff),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(
                                  bottom: 20,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: (widget.data[i]["grants_data_object"])
                                      .map<Widget>(
                                        (e) => Container(
                                          child: Column(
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
                                                          color:
                                                              Color(0xff0a5b9a),
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                        ),
                                                      ),
                                                    )),
                                              ),
                                              Container(
                                                margin: EdgeInsets.only(
                                                    right: 10, left: 0),
                                                child: Container(
                                                  alignment: Alignment.topLeft,
                                                  child: Container(
                                                    height: 45,
                                                    child: Padding(
                                                      padding: EdgeInsets.all(0),
                                                      child: Text(
                                                          "${e["type"].toString()}"),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                child: Container(
                                                  alignment: Alignment.topLeft,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 0,
                                                      right: 0,
                                                      top: 20,
                                                      bottom: 10,
                                                    ),
                                                    child: Text(
                                                      'Amount',
                                                      style: TextStyle(
                                                        color: Color(0xff0a5b9a),
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w300,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                margin: EdgeInsets.only(
                                                    right: 10, left: 0),
                                                child: Container(
                                                  alignment: Alignment.topLeft,
                                                  child: Container(
                                                    height: 45,
                                                    child: Padding(
                                                      padding: EdgeInsets.all(0),
                                                      child: Text(
                                                          "${e["cash_amount"].toString()}"),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
