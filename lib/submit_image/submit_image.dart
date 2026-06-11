import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import "package:flutter/material.dart";
import 'package:image_picker/image_picker.dart';

import '../c.dart';
import '../store.dart';

// import 'package:image_selector_formfield/image_selector_formfield.dart';
// import 'package:form_builder_image_picker/form_builder_image_picker.dart';
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:image_selector_formfield/image_selector_formfield.dart';

class SubmitImage extends StatefulWidget {
  const SubmitImage({Key? key}) : super(key: key);

  @override
  _SubmitImageState createState() => _SubmitImageState();
}

// class ApiImage {
//   final String imageUrl;
//   final String id;
//   ApiImage({
//     required this.imageUrl,
//     required this.id,
//   });
// }
class _SubmitImageState extends State<SubmitImage> {
  // final _formKey = GlobalKey<FormBuilderState>();
  var loading = false;
  var _showPrompt = false;
  var resJson;

  final _sections = [
    "General",
    "Sanitation",
    "Security",
    "Sports / Recreational Facilities",
    "School Structure",
    "Furniture"
  ];
  String? _currentSection;

  List errorBag = [];
  final title = TextEditingController();
  final description = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  XFile? _imageFile;
  List<XFile>? _imageFileList;
  List<File>? _files;

  void initState() {
    super.initState();
  }

  FutureOr<void> _showChoiceDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              "CHOOSE OPTION",
              style: TextStyle(color: Colors.blue),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  const Divider(
                    height: 1,
                    color: Colors.blue,
                  ),
                  // ListTile(
                  //   onTap: () {
                  //     // _openGallery(context);
                  //   },
                  //   title: const Text("Gallery"),
                  //   leading: const Icon(
                  //     Icons.account_box,
                  //     color: Colors.blue,
                  //   ),
                  // ),
                  // const Divider(
                  //   height: 1,
                  //   color: Colors.blue,
                  // ),
                  // ListTile(
                  //   onTap: () {
                  //     // _openCamera(context);
                  //   },
                  //   title: const Text("Camera"),
                  //   leading: const Icon(
                  //     Icons.camera,
                  //     color: Colors.blue,
                  //   ),
                  // ),
                  // const Divider(
                  //   height: 1,
                  //   color: Colors.blue,
                  // ),
                  // _selectMultipleFromDesktop
                  Platform.isWindows
                      ? ListTile(
                          onTap: () {
                            _selectMultipleFromDesktop(context);
                          },
                          title: const Text("Select Multiple Images"),
                          leading: const Icon(
                            Icons.camera,
                            color: Colors.blue,
                          ),
                        )
                      : ListTile(
                          onTap: () {
                            _selectMultiple(context);
                          },
                          title: const Text("Select Multiple Images"),
                          leading: const Icon(
                            Icons.camera,
                            color: Colors.blue,
                          ),
                        ),
                ],
              ),
            ),
          );
        });
  }

  void _openCamera(BuildContext context) async {
    final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 50,
        maxHeight: 500,
        maxWidth: 500);

    setState(() {
      if (pickedFile != null) {
        _imageFile = pickedFile;
      }
    });

    _imageFileList!.add(_imageFile!);
    print(pickedFile);

    Navigator.pop(context);
  }

  void _openGallery(BuildContext context) async {
    final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 50,
        maxHeight: 500,
        maxWidth: 500);

    setState(() {
      if (pickedFile != null) {
        _imageFile = pickedFile;
      }
    });

    print(pickedFile);

    Navigator.pop(context);
  }

  void _selectMultiple(BuildContext context) async {
    final pickedFileList = await _picker.pickMultiImage(
      maxWidth: 500,
      maxHeight: 500,
      imageQuality: 50,
    );

    setState(() {
      _imageFileList = pickedFileList;
    });

    print(pickedFileList);

    Navigator.pop(context);
  }

  void _selectMultipleFromDesktop(BuildContext context) async {
    print("SELECT MULTIPLE IMAGE SFROM DESKTOP");

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ["jpg", "png"],
    );

    if (result != null) {
      setState(() {
        _files = result.paths.map((path) => File(path!)).toList();
      });
      Navigator.of(context).pop();
    } else {
      print("user cancelled the picker");
    }
  }

  void _submitDesktop() async {
    print("DESKTOP SUBMIT IMAGE");

    FormData? formData;
    var images = [];
    errorBag.clear();

    // if ( !formKey.currentState!.validate()) {
    //   return;
    // }

    for (int i = 0; i < _files!.length; i++) {
      images.add((_files![i]));
    }

    print(images[0]);

    formData = FormData.fromMap({
      "images[]": [
        MultipartFile.fromFileSync(images[0].path),
      ],
      "name": title.text,
      "description": description.text,
      "section": _currentSection,
    });

    if (images.length > 2) {
      await alertDialog(context, "Images to be uploaded cannot exceed two(2)");
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var dio = Store.dioRun();

    try {
      var token = await Store.getToken();

      print("TOKEN -----------$token");

      var headers = {
        "authorization": "Bearer $token",
        "content-type": "multipart/form-data",
        "accept": "application/json"
      };

      var options = Options(headers: headers);

      var dio = Store.dioRun();

      var res = await dio.post("$BASE_URL/images/upload",
          data: formData, options: options);
      Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'Image Submitted Successfully');
        // print("DATA ------${res.data}");
        Navigator.pop(context);
        print("SENT");
        print(res.data);
      }
    } catch (e) {
      print("NOT SENT");
      Navigator.pop(context);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        errorBag.add(e.response);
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

  void _submitMobile() async {
    print("MOBILE SUBMIT IMAGE");

    FormData? formData;
    var images = [];
    errorBag.clear();

    for (int i = 0; i < _imageFileList!.length; i++) {
      images.add((_imageFileList![i]));
    }

    print(images[0]);

    formData = FormData.fromMap({
      "images[]": [
        MultipartFile.fromFileSync(images[0].path),
        if (images.length > 1) MultipartFile.fromFileSync(images[1].path)
      ],
      "name": title.text,
      "description": description.text,
      "section": _currentSection,
    });

    if (images.length > 2) {
      await alertDialog(
          context, "Images to be uploaded cannot exceed two(2) . ");
      return;
    }

    setState(() {
      loading = true;
    });

    showLoaderDialog(context);

    var dio = Store.dioRun();

    try {
      var token = await Store.getToken();

      print("TOKEN -----------$token");

      var headers = {
        "authorization": "Bearer $token",
        "content-type": "multipart/form-data",
        "accept": "application/json"
      };

      var options = Options(headers: headers);

      var res = await dio.post("$BASE_URL/images/upload",
          data: formData, options: options);
      Navigator.pop(context);
      if (res.data['success']) {
        await alertDialog(context, 'Image Submitted Successfully');
        // print("DATA ------${res.data}");
        Navigator.pop(context);
        print("SENT");
        print(res.data);
      }
    } catch (e) {
      print("NOT SENT");
      Navigator.pop(context);
      if (e is DioError) {
        if (e.response == null) {
          setState(() {
            errorBag.add(e.message);
            loading = false;
          });
          return;
        }

        errorBag.add(e.response);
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
  void dispose() {
    title.dispose();
    description.dispose();
    super.dispose();
  }

  _showPrompDialog(BuildContext context, String message, String status) {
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

  @override
  Widget build(BuildContext context) {
    print("IMAGE LIST LENGTH ---------------${_imageFileList?.length}");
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
                  padding: const EdgeInsets.all(10),
                  child: Image.asset('assets/images/app_icon.png'),
                ),
              );
            },
          ),
          title: const Text(
            'Submit Image',
            style: TextStyle(
                color: Color(0xff3e3956),
                fontSize: 20,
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
        body: Platform.isWindows
            ? buildSingleChildScrollViewDesktop(context)
            : buildColumnMobile(context),
      ),
    );
  }

  Column buildColumnMobile(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          margin: const EdgeInsets.only(bottom: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 15),
                child: Container(
                    alignment: Alignment.topLeft,
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 10,
                        right: 10,
                        top: 15,
                        bottom: 10,
                      ),
                      child: Text(
                        'Image Title',
                        style: TextStyle(
                          color: Color(0xff0a5b9a),
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    )),
              ),
              Container(
                margin: const EdgeInsets.only(right: 10, left: 10),
                child: Container(
                  alignment: Alignment.topLeft,
                  child: Container(
                    height: 45,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: title,
                        textAlign: TextAlign.left,
                        decoration: const InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            hintText: 'Enter Image Title',
                            hintStyle: TextStyle(
                                color: Color(0xffc8ccd0),
                                fontSize: 16,
                                fontWeight: FontWeight.w400)),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Container(
          child: _imageFileList != null
              ? Expanded(
                  child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3),
                      itemCount: _imageFileList?.length,
                      itemBuilder: (BuildContext ctx, int i) {
                        return Image.file(
                          File(_imageFileList![i].path),
                          fit: BoxFit.cover,
                          width: 200,
                          height: 200,
                        );
                      }),
                )
              : null,
        ),
        Column(
          children: [
            GestureDetector(
              onTap: () => _showChoiceDialog(context),
              child: Container(
                child: Image.asset(
                  "assets/images/gallery.png",
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 15),
                child: Container(
                    alignment: Alignment.topLeft,
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                        right: 10,
                        top: 15,
                        bottom: 10,
                      ),
                      child: Text(
                        'Image Description',
                        style: TextStyle(
                          color: Color(0xff0a5b9a),
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    )),
              ),
              Container(
                margin: const EdgeInsets.only(right: 15, left: 5),
                child: Container(
                  alignment: Alignment.topLeft,
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: TextField(
                        keyboardType: TextInputType.text,
                        controller: description,
                        maxLines: null,
                        textAlign: TextAlign.left,
                        decoration: const InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff0a5b9a)),
                            ),
                            hintText: 'Enter Image Description Here',
                            hintStyle: TextStyle(
                                color: Color(0xffc8ccd0),
                                fontSize: 16,
                                fontWeight: FontWeight.w400)),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 15),
                child: Container(
                    alignment: Alignment.topLeft,
                    child: const Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                        right: 10,
                        top: 25,
                        bottom: 5,
                      ),
                      child: Text(
                        'Select Section',
                        style: TextStyle(
                          color: Color(0xff0a5b9a),
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    )),
              ),
              Container(
                margin: const EdgeInsets.only(right: 15, left: 5),
                child: Container(
                  alignment: Alignment.topLeft,
                  child: Container(
                    height: 45,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom:
                            BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(0),
                      child: DropdownButtonFormField<String>(
                        value: _currentSection,
                        items: _sections.map((section) {
                          return DropdownMenuItem(
                            value: section,
                            child: Text(
                              '$section',
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (val) =>
                            setState(() => _currentSection = val),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          margin:
              const EdgeInsets.only(top: 50, bottom: 20, left: 20, right: 20),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              // backgroundColor: const Color(0xff00c66f),
              minimumSize: Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
                side: const BorderSide(color: Color(0xff00c66f)),
              ),
            ),
            onPressed: Platform.isWindows ? _submitDesktop : _submitMobile,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding:
                      EdgeInsets.only(top: 8, right: 8, bottom: 8, left: 70),
                  child: Text(
                    'Submit Image',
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
                  child: new Icon(
                    Icons.reply,
                    color: const Color(0xffffffff),
                    size: 30.0,
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  SingleChildScrollView buildSingleChildScrollViewDesktop(
      BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsets.only(bottom: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 15),
                  child: Container(
                      alignment: Alignment.topLeft,
                      child: const Padding(
                        padding: EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 15,
                          bottom: 10,
                        ),
                        child: Text(
                          'Image Title',
                          style: TextStyle(
                            color: Color(0xff0a5b9a),
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      )),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 10, left: 10),
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: Container(
                      height: 45,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: TextFormField(
                          keyboardType: TextInputType.text,
                          controller: title,
                          textAlign: TextAlign.left,
                          decoration: const InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xff0a5b9a)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xff0a5b9a)),
                              ),
                              border: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xff0a5b9a)),
                              ),
                              hintText: 'Enter Image Title',
                              hintStyle: TextStyle(
                                  color: Color(0xffc8ccd0),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400)),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Column(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 5),
                child: _files != null
                    ? Image.file(
                        File(_files![0].path),
                        fit: BoxFit.cover,
                        width: 300,
                        height: 300,
                      )
                    : null,
              ),
            ],
          ),
          Container(
            child: GestureDetector(
              onTap: () => _showChoiceDialog(context),
              child: Container(
                child: Image.asset(
                  "assets/images/gallery.png",
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 15),
                  child: Container(
                      alignment: Alignment.topLeft,
                      child: const Padding(
                        padding: EdgeInsets.only(
                          left: 5,
                          right: 10,
                          top: 15,
                          bottom: 10,
                        ),
                        child: Text(
                          'Image Description',
                          style: TextStyle(
                            color: Color(0xff0a5b9a),
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      )),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 15, left: 5),
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: Container(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: TextField(
                          keyboardType: TextInputType.text,
                          controller: description,
                          maxLines: null,
                          textAlign: TextAlign.left,
                          decoration: const InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xff0a5b9a)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xff0a5b9a)),
                              ),
                              border: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xff0a5b9a)),
                              ),
                              hintText: 'Enter Image Description Here',
                              hintStyle: TextStyle(
                                  color: Color(0xffc8ccd0),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400)),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 15),
                  child: Container(
                      alignment: Alignment.topLeft,
                      child: const Padding(
                        padding: EdgeInsets.only(
                          left: 5,
                          right: 10,
                          top: 25,
                          bottom: 5,
                        ),
                        child: Text(
                          'Select Section',
                          style: TextStyle(
                            color: Color(0xff0a5b9a),
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      )),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 15, left: 5),
                  child: Container(
                    alignment: Alignment.topLeft,
                    child: Container(
                      height: 45,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom:
                              BorderSide(width: 1.0, color: Color(0xff0a5b9a)),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: DropdownButtonFormField<String>(
                          value: _currentSection,
                          items: _sections.map((section) {
                            return DropdownMenuItem(
                              value: section,
                              child: Text(
                                '$section',
                                style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (val) =>
                              setState(() => _currentSection = val),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin:
                const EdgeInsets.only(top: 50, bottom: 20, left: 20, right: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                // backgroundColor: const Color(0xff00c66f),
                minimumSize: Size(double.infinity, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  side: const BorderSide(color: Color(0xff00c66f)),
                ),
              ),
              onPressed: Platform.isWindows ? _submitDesktop : _submitMobile,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Padding(
                    padding:
                        EdgeInsets.only(top: 8, right: 8, bottom: 8, left: 70),
                    child: Text(
                      'Submit Image',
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
                    child: new Icon(
                      Icons.reply,
                      color: const Color(0xffffffff),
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
