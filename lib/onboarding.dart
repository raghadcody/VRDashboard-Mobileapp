import 'package:flutter/material.dart';
import 'package:vrkido_dashboard/SignUp.dart';
import 'package:vrkido_dashboard/login.dart';
import 'package:vrkido_dashboard/Login.dart';

class onboarding1 extends StatefulWidget
{
  const onboarding1({super.key});

  @override
  State<onboarding1> createState() => _onboarding1State();
}

class _onboarding1State extends State<onboarding1>
{
  @override
  Widget build(BuildContext context)
  {
    return Scaffold
      (
      body: SafeArea
        (
        child: Padding
          (
          padding:  EdgeInsets.symmetric(horizontal: 25),
          child: Column
            (
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [


              Center(
                child: Image.asset(
                  'assets/images/Public health-amico 1.png',
                  fit: BoxFit.contain,
                ),
              ),

               SizedBox(height: 12),


               Text(
                "Here When You Need Us Most",textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF401AB0),
                ),
              ),

               SizedBox(height: 15),



               Text(
                "No waiting rooms, just real doctors ready to assist you when you need them most.",textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),

               Spacer(),
              //const SizedBox(height: 20),


              ElevatedButton(
          onPressed: ()
          {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  SignUp()),
            );

          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurpleAccent.shade200,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(

              borderRadius: BorderRadius.circular(17),
            ),

            padding:  EdgeInsets.symmetric(
              horizontal: 100,
              vertical: 20,
            ),

            elevation: 5,
            shadowColor: Colors.black54,
          ),
          child:  Text(
                'Get Started',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ),

               SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }


}

