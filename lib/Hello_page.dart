// ignore_for_file: file_names

import 'package:application_3/log_in.dart';
import 'package:application_3/sign_up.dart';
import 'package:flutter/material.dart';

// ignore: camel_case_types
class Hello_page extends StatelessWidget {
  const Hello_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 150, left: 7),
            child: Image.asset("images/logo1.jpg", width: 120, height: 120),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 7.0, top: 30.0),
            child: Text(
              "Hello!",
              style: TextStyle(
                color: Colors.black,
                fontSize: 30,
                fontWeight: .bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50.0),
            child: Text(
              "Best place write life stories and share your journey experinces",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
          SizedBox(height: 40),
          MaterialButton(
            color: Color(0xFF673AB7),
            minWidth: 350,
            height: 45,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => log_in()));
            },
            child: Text(
              "LOGIN",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
          ),
          SizedBox(height: 10),
          MaterialButton(
            minWidth: 350,
            height: 45,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: const BorderSide(color: Color(0xFF673AB7), width: 2),
            ),

            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => SignUp()));
            },
            child: Text(
              "SIGNUP",
              style: TextStyle(
                color: Color(0xFF673AB7),
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
