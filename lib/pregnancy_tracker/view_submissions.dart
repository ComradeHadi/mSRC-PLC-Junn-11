import 'package:flutter/material.dart';

import 'girls_pregnancy.dart';

class ViewSubmissions extends StatefulWidget {
  final SubmissionType submissionType;

  const ViewSubmissions({super.key, required this.submissionType});

  @override
  State<ViewSubmissions> createState() => _ViewSubmissionsState();
}

class _ViewSubmissionsState extends State<ViewSubmissions> {
  @override
  Widget build(BuildContext context) {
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
        title: const Text(
          'Girls Pregnancy',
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
      body: Text("Type : ${widget.submissionType.name}"),
    );
  }
}
