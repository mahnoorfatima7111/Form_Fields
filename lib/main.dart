import 'package:flutter/material.dart';
import 'package:flutter_form_feilds/drop_down.dart';

import 'package:flutter_form_feilds/my_text_feild.dart';
import 'package:flutter_form_feilds/string_validation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form_Feilds',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 1, 50, 53),
        ),
      ),
      home: const MyHomePage(title: 'Contact Us'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;
  // List<String> radioOption = ['option1', 'option2', 'option3', 'option4'];
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  GlobalKey<FormState> key = GlobalKey<FormState>();

  void _btnValidator() {
    setState(() {
      key.currentState?.validate();
    });
  }

  final _focusNodeEmail = FocusNode();
  final _focusNodeFirstName = FocusNode();
  final _focusNodeLastName = FocusNode();
  final _focusNodeAddress = FocusNode();
  final _focusNodePosition = FocusNode();
  final _focusNodePhoneNum = FocusNode();
  final _focusNodeBTNSend = FocusNode();

  bool checkBoxOption1 = false;
  bool checkBoxOption2 = false;
  bool checkBoxOption3 = false;
  bool checkBoxOption4 = false;

  List<String> radioOption = ['option1', 'option2', 'option3', 'option4'];
  late String currentOption = radioOption[0];

  String? groupValue;

  void onChange(String value) {
    setState(() {
      // groupValue = value!;
      currentOption = value.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var width = size.width;
    var height = size.height;

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 1, 50, 53),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 53, 121, 155),
        title: Text(widget.title),
      ),

      body: Center(
        child: SizedBox(
          width: width * 0.70,
          // height: height * 0.90,
          child: Form(
            key: key,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: height * 0.10,
                  child: MyTextFeild(
                    labelText: 'Email',
                    focusingNode: _focusNodeEmail,
                    focus: true,
                    validator: (value) {
                      if (value == null) {
                        return 'Email required!';
                      }
                      if (!value.contains('@')) {
                        return 'Invalid Email';
                      }
                      return null;
                    },
                  ),
                ),

                Row(
                  children: [
                    Flexible(
                      child: SizedBox(
                        height: height * 0.10,
                        child: MyTextFeild(
                          labelText: 'First Name',
                          focusingNode: _focusNodeFirstName,
                          focus: false,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Required';
                            }
                            if (!value.isAlphabet) {
                              return 'Only Letters are allowed';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),

                    Flexible(
                      child: SizedBox(
                        height: height * 0.1,
                        child: MyTextFeild(
                          labelText: 'Last Name',
                          focusingNode: _focusNodeLastName,
                          focus: false,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Required';
                            }
                            if (!value.isAlphabet) {
                              return 'Only Letters are allowed';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Nature of your inquiry:',
                    textAlign: TextAlign.start,

                    style: TextStyle(
                      color: Color.fromARGB(255, 91, 199, 205),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Row(
                  children: <Widget>[
                    Expanded(
                      child: ListTile(
                        title: Text(
                          'General Inquiry',
                          style: TextStyle(color: Colors.white),
                        ),
                        leading: Radio<String>(
                          value: radioOption[0],
                          groupValue: currentOption,
                          activeColor: Color.fromARGB(255, 91, 199, 205),
                          onChanged: (value) {
                            setState(() {
                              currentOption = value!;
                            });
                          },
                        ),
                      ),
                    ),

                    Expanded(
                      child: ListTile(
                        title: Text(
                          'Technical Support',
                          style: TextStyle(color: Colors.white),
                        ),
                        leading: Radio<String>(
                          value: radioOption[1],
                          groupValue: currentOption,
                          activeColor: Color.fromARGB(255, 91, 199, 205),
                          onChanged: (value) {
                            setState(() {
                              currentOption = value!;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                Row(
                  children: <Widget>[
                    Expanded(
                      child: ListTile(
                        title: Text(
                          'Partnership Opportunity',
                          style: TextStyle(color: Colors.white),
                        ),
                        leading: Radio<String>(
                          value: radioOption[2],
                          groupValue: currentOption,
                          activeColor: Color.fromARGB(255, 91, 199, 205),
                          onChanged: (value) {
                            // onChange(value!);
                            setState(() {
                              currentOption = value!;
                            });
                          },
                        ),
                      ),
                    ),

                    Expanded(
                      child: ListTile(
                        title: Text(
                          'Billing Question',
                          style: TextStyle(color: Colors.white),
                        ),
                        leading: Radio<String>(
                          value: radioOption[3],
                          groupValue: currentOption,
                          activeColor: Color.fromARGB(255, 91, 199, 205),
                          onChanged: (value) {
                            // onChange(value!);
                            setState(() {
                              currentOption = value!;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: height * 0.1,
                  child: MyTextFeild(
                    labelText: 'Address (Optional)',
                    focusingNode: _focusNodeAddress,
                    hint: 'Optional',
                    focus: false,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Flexible(
                      child: SizedBox(
                        height: height * 0.1,
                        child: DropDown(focusingNode: _focusNodePosition),
                      ),
                    ),

                    Flexible(
                      child: SizedBox(
                        height: height * 0.1,
                        child: MyTextFeild(
                          labelText: 'Phone Number',
                          focusingNode: _focusNodePhoneNum,
                          focus: false,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Phone Number required!';
                            }
                            if (!value.isPhoneNumber) {
                              return 'Invalid Phone Number';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Which services are you interested in:',
                    textAlign: TextAlign.start,

                    style: TextStyle(
                      color: Color.fromARGB(255, 91, 199, 205),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Row(
                  children: [
                    Checkbox(
                      value: checkBoxOption1,
                      onChanged: (value) => setState(() {
                        checkBoxOption1 = value!;
                      }),
                    ),
                    Text(
                      "Web Development",
                      style: TextStyle(color: Colors.white),
                    ),

                    Checkbox(
                      value: checkBoxOption2,
                      onChanged: (value) => setState(() {
                        checkBoxOption2 = value!;
                      }),
                    ),
                    Text(
                      "UX / UI Design",
                      style: TextStyle(color: Colors.white),
                    ),

                    Checkbox(
                      value: checkBoxOption3,
                      onChanged: (value) => setState(() {
                        checkBoxOption3 = value!;
                      }),
                    ),
                    Text(
                      "Digital Marketing",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                SizedBox(
                  height: height * 0.07,
                  width: width * 0.19,
                  child: ElevatedButton(
                    focusNode: _focusNodeBTNSend,
                    onPressed: () {
                      if (key.currentState?.validate() ?? true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Request Sent!'),
                            duration: Duration(seconds: 2),
                            backgroundColor: Color.fromARGB(255, 53, 121, 155),
                          ),
                        );
                      }
                    },
                    child: Text(
                      'Send',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
