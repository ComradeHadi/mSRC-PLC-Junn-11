import 'package:flutter/material.dart';

// const BASE_URL = 'https://test-msrc-reborn.herokuapp.com/api';

// const BASE_URL = 'https://msrcghana.org/api';
const BASE_URL = 'https://field.msrcghana.org/api';

const ACCESS_TOKEN = 'token';
const USER_INFO = 'user_info';
const USER = 'user';

const SCHOOL_CLASSES = 'scool_classes';
const SUBJECT = 'subject';
const TEACHER = 'teacher';

const LEVEL = 'current_level';
const WEEK_DAY = 'week_current_day';
const WEEK_WEEK = 'week_current_week';
const WEEK_TERM = 'week_current_term';
const WEEK_WEEK_TERM = 'week_current_term_week';
const WEEK_SEM = 'week_current_sem';
const WEEK_WEEK_SEM = 'week_current_sem_week';
const WEEK_YEAR = 'week_current_year';

const TERM_WEEK = 'term_current_week';
const TERM_TERM = 'term_current_term';
const TERM_SEM = 'term_current_sem';
const TERM_YEAR = 'term_current_year';
const TERM_SEM_DAYS = 'term_current_semester_days';
const TERM_DAYS = 'term_current_days';

const WEEK_SEM_DAYS = 'week_current_semester_days';
const WEEK_TERM_DAYS = 'week_current_days';
const normal = 0;
const special_needs = 1;
const STREAM = 0;
const BOYS = 1;
const GIRLS = 2;

const Enrollments = 'Enrollment';
const Attendances = 'Attendance';
const Teacher_Attendance = 'Teacher Attendance';
const Text_Books = 'Text Books';
const Pupil_Performance = 'Pupil Performance';
const Record_Books = 'Record Books';
const Sports_Recreational = 'Sports Recreational';
const School_Structure = 'School Structure';
const Strands_Covered = 'Strands Covered';
const Furniture = 'Furniture';
const Community_Involvements = 'Community Involvement';
const Meeting = 'Meetings';
const General_Issues = 'General Issues';
const Grant_And_Support = "Grant and Support";

showLoaderDialog(BuildContext context) {
  AlertDialog alert = AlertDialog(
    content: Row(
      children: [
        const CircularProgressIndicator(),
        Container(
          margin: const EdgeInsets.only(left: 7),
          child: const Text("Loading..."),
        ),
      ],
    ),
  );
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}

alertDialog(BuildContext context, String message, {status = ''}) {
  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(status),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('Ok'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        );
      });
}

previewReleasedTeacherDialog(
    BuildContext context, List<Map<String, String>> info) {
  Widget cancelButton = TextButton(
    onPressed: () {
      Navigator.pop(context, false);
    },
    child: const Text(
      "Cancel",
      style: TextStyle(
        color: Colors.red,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
  );
  Widget ConfirmButton = TextButton(
    child: const Text(
      "Confirm",
      style: TextStyle(
        color: Color(0xff00c66f),
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      // Navigator.pop(context, true);
    },
  );

  List<Widget> _buildPreview(context, List<Map<String, String>> info) {
    List<Widget> widgets = [];

    info.forEach((element) {
      element.forEach((key, value) => {
            if (value.length > 0)
              {
                widgets.add(Row(children: [
                  Text("$key : "),
                  Expanded(
                      child: Text(
                    " $value",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  )),
                ]))
              }
          });
    });

    return widgets;
  }

  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Summary'),
          content: SingleChildScrollView(
            child: Column(children: [..._buildPreview(context, info)]),
          ),
          actions: <Widget>[cancelButton, ConfirmButton],
        );
      });
}

previewDialog(BuildContext context, List<Map<String, String>> info) {
  Widget cancelButton = TextButton(
    child: const Text(
      "Cancel",
      style: TextStyle(
        color: Colors.red,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, false);
    },
  );
  Widget ConfirmButton = TextButton(
    child: const Text(
      "Confirm",
      style: TextStyle(
        color: Color(0xff00c66f),
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, true);
    },
  );

  List<Widget> _buildPreview(context, List<Map<String, String>> info) {
    List<Widget> widgets = [];

    info.forEach((element) {
      element.forEach((key, value) => {
            if (value.length > 0)
              {
                widgets.add(Row(children: [
                  Text("$key : "),
                  Expanded(
                      child: Text(
                    " $value",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  )),
                ]))
              }
          });
    });

    return widgets;
  }

  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Summary'),
          content: SingleChildScrollView(
            child: Column(children: [..._buildPreview(context, info)]),
          ),
          actions: <Widget>[cancelButton, ConfirmButton],
        );
      });
}

previewDialog2(BuildContext context, List<Map<String, String>> info) {
  Widget cancelButton = TextButton(
    child: const Text(
      "",
      style: TextStyle(
        color: Colors.red,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      // Navigator.pop(context, false);
    },
  );
  Widget ConfirmButton = TextButton(
    child: const Text(
      "Okay",
      style: TextStyle(
        color: Color(0xff00c66f),
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, true);
    },
  );

  List<Widget> _buildPreview(context, List<Map<String, String>> info) {
    List<Widget> widgets = [];

    info.forEach((element) {
      element.forEach((key, value) => {
            if (value.length > 0)
              {
                widgets.add(Row(children: [
                  Text("$key : "),
                  Expanded(
                      child: Text(
                    " $value",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  )),
                ]))
              }
          });
    });

    return widgets;
  }

  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Data already exists'),
          content: SingleChildScrollView(
            child: Column(children: [..._buildPreview(context, info)]),
          ),
          actions: <Widget>[cancelButton, ConfirmButton],
        );
      });
}

confirmDialog(BuildContext context, List<Map<String, String>> info) {
  Widget cancelButton = TextButton(
    child: const Text(
      "Cancel",
      style: TextStyle(
        color: Colors.red,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, false);
    },
  );
  Widget ConfirmButton = TextButton(
    child: const Text(
      "Confirm",
      style: TextStyle(
        color: Color(0xff00c66f),
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, true);
    },
  );

  List<Widget> _buildPreview(context, List<Map<String, String>> info) {
    List<Widget> widgets = [];

    info.forEach((element) {
      element.forEach((key, value) => {
            if (value.length > 0)
              {
                widgets.add(Row(children: [
                  Text("$key : "),
                  Expanded(
                      child: Text(
                    " $value",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  )),
                ]))
              }
          });
    });

    return widgets;
  }

  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'TEACHER TO BE RELEASED',
            style: TextStyle(
              fontSize: 15,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(children: [..._buildPreview(context, info)]),
          ),
          actions: <Widget>[cancelButton, ConfirmButton],
        );
      });
}

confirmLogoutDialog(BuildContext context, List<Map<String, String>> info) {
  Widget cancelButton = TextButton(
    child: const Text(
      "NO",
      style: TextStyle(
        color: Colors.red,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, false);
    },
  );
  Widget ConfirmButton = TextButton(
    child: const Text(
      "YES",
      style: TextStyle(
        color: Color(0xff00c66f),
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
    onPressed: () {
      Navigator.pop(context, true);
    },
  );

  List<Widget> _buildPreview(context, List<Map<String, String>> info) {
    List<Widget> widgets = [];

    info.forEach((element) {
      element.forEach((key, value) => {
            if (value.length > 0)
              {
                widgets.add(Row(children: [
                  Text("$key "),
                  Expanded(
                      child: Text(
                    " $value",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  )),
                ]))
              }
          });
    });

    return widgets;
  }

  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '',
            style: TextStyle(
              fontSize: 15,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(children: [..._buildPreview(context, info)]),
          ),
          actions: <Widget>[cancelButton, ConfirmButton],
        );
      });
}
