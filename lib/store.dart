import 'dart:convert';
import 'dart:io';
import 'dart:async';


import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:msrc/models/school_class.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'c.dart';
import 'models/school.dart';
import 'models/subject.dart';
import 'models/teacher.dart';
import 'models/user.dart';

class Store {

  static List itineraries = [];

  static Dio dioRun () {
    Dio dio = Dio();
    final adapter = dio.httpClientAdapter as IOHttpClientAdapter;
    adapter.createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
    return dio;
  }


  static void setToken(String token) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(ACCESS_TOKEN, token);
  }

  static FutureOr<String?> getToken() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.getString(ACCESS_TOKEN);
  }

  static void setUserInfo(Map<String, dynamic> userInfo) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(USER_INFO, jsonEncode(userInfo));
  }

  static FutureOr<User> getUser() async {
    var prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> json = jsonDecode(prefs.getString(USER_INFO)!);

    return User.fromJson(json);
  }

  static FutureOr<School> getSchool() async {
    var prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> json =
        jsonDecode(prefs.getString(USER_INFO)!)['school'];
    return School.fromJson(json);
  }

  static void setCurrentWeekDetail(day, term_week, sem_week, term, sem, year,
      sem_days, term_days, level) async {
    var prefs = await SharedPreferences.getInstance();

    prefs.setString(LEVEL, level);
    prefs.setString(WEEK_DAY, day);
    prefs.setString(WEEK_WEEK_TERM, term_week);
    prefs.setString(WEEK_TERM, term);
    prefs.setString(WEEK_WEEK_SEM, sem_week);
    prefs.setString(WEEK_SEM, sem);
    prefs.setString(WEEK_YEAR, year);
    prefs.setString(WEEK_SEM_DAYS, sem_days);
    prefs.setString(WEEK_TERM_DAYS, term_days);
  }

  static FutureOr<Map<String, String?>> getCurrentWeekDetail() async {
    var prefs = await SharedPreferences.getInstance();
    var level = prefs.getString(LEVEL);
    var day = prefs.getString(WEEK_DAY);
    var term_week = prefs.getString(WEEK_WEEK_TERM);
    var sem_week = prefs.getString(WEEK_WEEK_SEM);
    var term = prefs.getString(WEEK_TERM);
    var sem = prefs.getString(WEEK_SEM);
    var year = prefs.getString(WEEK_YEAR);
    var sem_days = prefs.getString(WEEK_SEM_DAYS);
    var term_days = prefs.getString(WEEK_TERM_DAYS);

    return {
      "level": level,
      "day": day,
      "term_week": term_week,
      "sem_week": sem_week,
      "term": term,
      "sem": sem,
      "year": year,
      "sem_days": sem_days,
      "term_days": term_days,
    };
  }

  static void setCurrentTermDetail(term, sem, year, sem_days, term_days) async {
    var prefs = await SharedPreferences.getInstance();

    prefs.setString(TERM_TERM, term);
    prefs.setString(TERM_SEM, sem);
    prefs.setString(TERM_YEAR, year);
    prefs.setString(TERM_SEM_DAYS, sem_days);
    prefs.setString(TERM_DAYS, term_days);

    print("---------${prefs.get(TERM_SEM)} ------------ TERM_SEM");
  }

  static FutureOr<Map<String, String?>> getCurrentTermDetail() async {
    var prefs = await SharedPreferences.getInstance();
    var term = prefs.getString(TERM_TERM);
    var sem = prefs.getString(TERM_SEM);
    var year = prefs.getString(TERM_YEAR);
    var sem_days = prefs.getString(TERM_SEM_DAYS);
    var term_days = prefs.getString(TERM_DAYS);

    return {
      "term": term,
      "sem": sem,
      "year": year,
      "sem_days": sem_days,
      "term_days": term_days,
    };
  }

  static int convertStrToInt(term) {
    var term_int = null;

    if (term == '1st') {
      term_int = 1;
    } else if (term == '2nd') {
      term_int = 2;
    } else if (term == '3rd') {
      term_int = 3;
    }

    return term_int;
  }

  static void setSchoolClasses(list) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(SCHOOL_CLASSES, jsonEncode(list));
  }

  static FutureOr<List<SchoolClass>> getSchoolClasses() async {
    var prefs = await SharedPreferences.getInstance();
    return SchoolClass.decode(prefs.getString(SCHOOL_CLASSES)!);
  }

  static void setTeachers(list) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(TEACHER, jsonEncode(list));
  }

  static FutureOr<List<Teacher>> getTeachers() async {
    var prefs = await SharedPreferences.getInstance();
    return Teacher.decode(prefs.getString(TEACHER)!);
  }

  static void setSubjects(list) async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString(SUBJECT, jsonEncode(list));
  }

  static FutureOr<List<Subject>> getSubjects() async {
    var prefs = await SharedPreferences.getInstance();
    return Subject.decode(prefs.getString(SUBJECT)!);
  }
}
