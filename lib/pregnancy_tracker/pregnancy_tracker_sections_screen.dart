import 'package:flutter/material.dart';
import 'package:msrc/pregnancy_tracker/girls_pregnancy.dart';
import 'package:msrc/pregnancy_tracker/view_submissions.dart';

class PregnancyTrackerSectionsScreen extends StatelessWidget {
  const PregnancyTrackerSectionsScreen({Key? key}) : super(key: key);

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
      body: Center(
        child: Container(
          constraints: const BoxConstraints.expand(),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/images/bg_with_image.jpg'),
                  fit: BoxFit.cover)),
          child: ListView(
            padding: const EdgeInsets.only(
                top: 30, bottom: 10, left: 8, right: 8),
            children: [
              _buildOption(
                context,
                "Weekly",
                const GirlsPregnancy(submissionType: SubmissionType.weekly),
              ),
              _buildOption(
                context,
                "Termly",
                const GirlsPregnancy(submissionType: SubmissionType.termly),
              ),
              _buildOption(
                context,
                "View Submissions",
                const ViewSubmissions(submissionType: SubmissionType.weekly),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(BuildContext context, String title, Widget screen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
      child:  Container(
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius:
          BorderRadius.circular(5.0),
          color: Color(0xffffffff),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 50,
                width: 50,
                margin: EdgeInsets.only(
                    bottom: 0,
                    right: 10,
                    left: 10),
                child: Image.asset(
                    'assets/images/weekly.png'),
              ),
            ),
            Container(
                child:  Padding(
                  padding: EdgeInsets.all(1),
                  child:  Text(
                    title,
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )),
          ],
        ),
      ),
      // child: Container(
      //   margin: const EdgeInsets.only(bottom: 10),
      //   padding: const EdgeInsets.all(16),
      //   decoration: BoxDecoration(
      //     borderRadius: BorderRadius.circular(5.0),
      //     color: Colors.white,
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.grey.withOpacity(0.3),
      //         blurRadius: 5,
      //         spreadRadius: 2,
      //       )
      //     ],
      //   ),
      //   child: Text(
      //     title,
      //     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
      //   ),
      // ),
    );
  }
}
