import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:relearn/pages/forget_password.dart';
import 'package:relearn/pages/signpage.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // final emailc = TextEditingController();
    // final passwordc = TextEditingController();
    String email;
    String password;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "LOG IN",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            height: size.height * 0.4,
            width: size.width * 1.0,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: size.height * 0.2,

                      child: Image.asset('assets/images/login.png'),
                    ),
                  ),
                  Text(
                    "WELCOME TO LOGIN PAGE",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Container(
              height: size.height * 0.1,
              width: size.width * 0.8,
              child: TextField(
                onChanged: (value) {
                  email = value;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username',
                ),
                // controller: emailc,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Container(
              height: size.height * 0.1,
              width: size.width * 0.8,
              child: TextField(
                onChanged: (value) {
                  password = value;
                },
                obscureText: !_passwordVisible,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),

                  labelText: 'Password',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _passwordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _passwordVisible = !_passwordVisible;
                      });
                    },
                  ),
                ),
                // controller: passwordc,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Container(
              alignment: Alignment.bottomRight,
              height: size.height * 0.1,
              width: size.width * 0.8,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return const ForgetPassword();
                      },
                    ),
                  );
                },
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),

                onPressed: () {},
                child: Text("LOG IN"),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return const Signpage();
                      },
                    ),
                  );
                },
                child: Text("SIGN UP"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
