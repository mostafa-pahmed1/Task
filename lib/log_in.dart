import 'package:application_3/home.dart';
import 'package:application_3/sign_up.dart';
import 'package:flutter/material.dart';

// ignore: camel_case_types, must_be_immutable
class log_in extends StatefulWidget {
  const log_in({super.key});

  @override
  State<log_in> createState() => _log_inState();
}

// ignore: camel_case_types
class _log_inState extends State<log_in> {
  TextEditingController controller = TextEditingController();

  TextEditingController controller1 = TextEditingController();
  GlobalKey<FormState> key = GlobalKey();
  bool m = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: key,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  "Welcome!",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: .bold,
                    letterSpacing: 2,
                    height: 2,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  "sign in to countinue",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 18,
                    fontWeight: .bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20, top: 50),
                child: TextFormField(
                  controller: controller,
                  validator: (value) =>
                      EmailValidator(value!).isValidEmail() ? null : "Eror Email",
                  decoration: InputDecoration(
                    hintText: "Email",
                    prefixIcon: Icon(Icons.email),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.black, width: 2),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.grey, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.green, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    filled: true,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20, top: 25),
                child: TextFormField(
                  controller: controller1,
                  validator: (value) =>
                      value!.length > 8 ? null : "Eror Password",
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: Icon(Icons.lock),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.black, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.green, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.grey, width: 2),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          m = !m;
                        });
                      },
                      icon: m
                          ? Icon(Icons.visibility)
                          : Icon(Icons.visibility_off_outlined),
                    ),
                    filled: true,
                  ),
                  obscureText: m ? false : true,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Padding(
                  padding: const EdgeInsets.only(left: 235.0),
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: Color(0xFF673AB7),
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 26.0),
                child: MaterialButton(
                  color: Color(0xFF673AB7),
                  minWidth: 350,
                  height: 45,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  onPressed: () {
                    if (key.currentState!.validate()) {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => const Home()),
                        (Route<dynamic> route) => false,
                      );
                    }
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
              ),
              Row(
                children: [
                  SizedBox(height: 60),
                  Expanded(
                    child: Divider(
                      color: Colors.grey,
                      thickness: 2,
                      endIndent: 10,
                      indent: 10,
                    ),
                  ),
                  Text("or Social Media Login"),
                  Expanded(
                    child: Divider(
                      color: Colors.grey,
                      thickness: 2,
                      indent: 10,
                      endIndent: 10,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.g_mobiledata, color: Colors.red,),
                  Icon(Icons.facebook, color: Colors.blue),
                  Icon(Icons.apple),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 100, top: 45),
                child: Row(
                  children: [
                    Text(
                      "Dont have an account? ",
                      style: TextStyle(color: Colors.black, fontWeight: .bold),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => SignUp()),
                        );
                      },
                      child: Text(
                        "Sign up",
                        style: TextStyle(
                          color: Color(0xFF673AB7),
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}
