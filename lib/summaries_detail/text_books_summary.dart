import 'package:flutter/cupertino.dart';
import "package:flutter/material.dart";

class TextBookSummary extends StatefulWidget {
  final List<dynamic> data;

  const TextBookSummary({Key? key, required this.data}) : super(key: key);

  @override
  _TextBookSummaryState createState() => _TextBookSummaryState();
}

class _TextBookSummaryState extends State<TextBookSummary> {

  var _kg_subject =[{"name":" Numeracy"},{"name":"Literacy"}, {"name":"OWOP"}];
  var _primary_subjects =[{"name":"English"},{"name":"Mathematics"}, {"name":"OWOP"},
    {"name":"Science"}, {"name":"French"}, {"name":"P.E"}, {"name":"RME"}, {"name":"Computing"}, {"name": "Ghanaian Language"}];
  var _jhs_subjects =[{"name":"English"},{"name":"Mathematics"}, {"name":"OWOP"},
    {"name":"Science"}, {"name":"French"}, {"name":"P.E"}, {"name":"RME"}, {"name":"Computing"}, {"name": "Ghanaian Language"},
    {"name":"Social Studies"}, {"name":"BDT"},{"name":"Arabic"}];
  // List<Subject> _
  var _data_source;

  @override
  void initState() {
    setState(() {
      _data_source = _kg_subject;
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    print("-------------DATA -------${widget.data}");
    return MaterialApp(
      debugShowCheckedModeBanner: false,theme: ThemeData(
    useMaterial3: false,),      home: Scaffold(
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
            'TEXT BOOKS SUMMARY',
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
        body: Column(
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
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'TEXT BOOKS SUMMARY',
                          style: TextStyle(
                            color: Color(0xff000000),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      child: Row(
                        children: [
                          const Padding(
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
                              "${widget.data[0]['school']['name']}",
                              style: const TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 17,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      child: Row(
                        children: [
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
                              "${widget.data[0]['term']}rd Term",
                              style: const TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 17,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                        child: Row(
                      children: [
                        const Padding(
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
                            "${widget.data[0]['year']}",
                            style: const TextStyle(
                                color: Color(0xff000000),
                                fontSize: 17,
                                fontWeight: FontWeight.normal),
                          ),
                        ),
                      ],
                    )),
                    Container(
                      child: Row(
                        children: [
                          const Padding(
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
                              "${widget.data[0]['school']['teacher_head']}",
                              style: const TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 17,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (widget.data.isEmpty)
              Column(
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(top: 10),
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
                            'No data submitted under ${widget.data[0]['term']}st Term ${widget.data[0]['year']}',
                            style: TextStyle(
                              color: Color(0xffffffff),
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        )),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10),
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
                ],
              ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.data.length,
                itemBuilder: (ctx, i) => Container(
                  child: Column(
                    children: <Widget>[
                      Container(
                        margin: EdgeInsets.only(
                          bottom: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: (widget.data[i]["text_books_data_object"]
                                  ["items"])
                              .map<Widget>(
                                (e) => Container(
                                  child: Column(
                                    children: [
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
                                              "${e['class_name']}",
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
                                        margin: EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 20,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Container(
                                              child: Container(
                                                  alignment: Alignment.topLeft,
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                      left: 0,
                                                      right: 0,
                                                    ),
                                                    child: Text(
                                                      'Subject',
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
                                                child: Padding(
                                                  padding: EdgeInsets.all(0),
                                                  child: Text(
                                                      "${e["subject_name"].toString()}"),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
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
                                                    'Number of Text Books',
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
                                                child: Padding(
                                                  padding: EdgeInsets.all(0),
                                                  child: Text(
                                                    e["number_of_text_books"] !=
                                                            null
                                                        ? "${e["number_of_text_books"].toString()}"
                                                        : "0",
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
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _getSubjects(int? value) {
    switch(value) {
      case 1:
        _data_source = _kg_subject;
        break;
      case 2:
        _data_source = _kg_subject;
        break;
      case 3:
        _data_source = _primary_subjects;
        break;
      case 4:
        _data_source = _primary_subjects;
        break;
      case 5:
        _data_source = _primary_subjects;
        break;
      case 6:
        _data_source = _primary_subjects;
        break;
      case 7:
        _data_source = _primary_subjects;
        break;
      case 8:
        _data_source = _primary_subjects;
        break;
      case 9:
        _data_source = _jhs_subjects;
        break;
      case 10:
        _data_source = _jhs_subjects;
        break;
      case 11:
        _data_source = _jhs_subjects;
        break;
    }
    return _data_source.map<Widget>((subject) {
      print("----------------subjects-------------${subject['name']}");
      var index = _data_source.indexOf(subject);
      return Column(
        children: [
          Container(
            margin: EdgeInsets.only(
              right: 15,
              top: 10,
              bottom: 15,
            ),
            color: Color(0xffe6e7e9),
            child: Container(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 10,
                  right: 20,
                  top: 15,
                  bottom: 15,
                ),
                child: Text(
                  subject['name'],
                  style: TextStyle(
                    color: Color(0xff000000),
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
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 15),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Color(0xff0a5b9a),
                          ),
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 15,
                              bottom: 15,
                            ),
                            child: Text(
                              'Number of Text Books',
                              style: TextStyle(
                                color: Color(0xffffffff),
                                fontStyle: FontStyle.italic,
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(right: 0),
                          child: Container(
                            alignment: Alignment.center,
                            child: Container(
                              height: 45,
                              child: Padding(
                                padding: EdgeInsets.only(left: 0),
                                child: Text("")
                              ),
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
        ],
      );
    }).toList();
  }
}
