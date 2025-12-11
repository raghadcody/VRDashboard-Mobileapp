import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class facebookpage extends StatefulWidget {
  const facebookpage({super.key});

  @override
  State<facebookpage> createState() => _facebookpageState();
}

class _facebookpageState extends State<facebookpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Facebook Page'),
      ),



    );
  }
}
