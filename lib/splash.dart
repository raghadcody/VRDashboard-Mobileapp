import 'package:flutter/material.dart';

import 'onboarding.dart';


class splash extends StatefulWidget
{
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash>
{
  @override
  void initState()
  {
    super.initState();

    Future.delayed(const Duration(seconds: 2), ()
    {
      Navigator.pushReplacement
        (
        context,
        MaterialPageRoute(builder: (context) =>  onboarding1()),
      );
    });
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/Screenshot 2025-11-28 211334.png',
              height: 200,
              width: 200,

            ),
            const SizedBox(height: 12),
            const Text(
              'VRKido Dashboard',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Color(0xFF401AB0),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}