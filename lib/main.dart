import 'package:flutter/material.dart';
import 'package:relearn/pages/forget_password.dart';
import 'package:relearn/pages/loginpage.dart';
import 'package:relearn/pages/signpage.dart';
import 'pages/cal.dart';

void main() {
  runApp(const MYAPP());
}

class MYAPP extends StatelessWidget {
  const MYAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Loginpage(),
      themeMode: ThemeMode.dark,
      theme: ThemeData(brightness: Brightness.dark, primarySwatch: Colors.grey),
      initialRoute: 'login',
      routes: {
        'login': (context) => Loginpage(),
        'sign': (context) => Signpage(),
        'forget': (context) => ForgetPassword(),
      },

      debugShowCheckedModeBanner: false,
    );
  }
}
