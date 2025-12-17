import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:vrkido_dashboard/Facebook%20login.dart';
import 'package:vrkido_dashboard/Login.dart';
import 'package:vrkido_dashboard/SignUp.dart';
import 'package:vrkido_dashboard/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget
{
  const MyApp({super.key});


  @override
  Widget build(BuildContext context)
  {
    return MaterialApp
    (
      title: 'Flutter Demo',
      theme: ThemeData
      (

      ),
      home:  splash(),
    );
  }
}
