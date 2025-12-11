import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:vrkido_dashboard/SignUp.dart';
import 'package:vrkido_dashboard/onboarding.dart';

class Login extends StatefulWidget {
  Login({super.key});


  @override
  State<Login> createState() => _loginState();
}

final emailcontroller = TextEditingController();
final passwordcontroller = TextEditingController();

class _loginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 30),
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              size: 20,
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) =>  onboarding1()),
              );

            },
          ),
        ),
      ),


      body: Column(
        children: [
          Expanded(

            child: Column(

              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                const SizedBox(height: 50),
                Center(
                  child: Text('Welcome Back',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF673AB7),
                  ),
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Login to get into the dashboard',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 40),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                  child: Column(
                    children: [

                      //Email
                      TextField(
                        controller: emailcontroller,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xB6BCD4).withOpacity(0.52),
                          hintText: 'Email Address',
                          hintStyle: TextStyle(
                            fontSize: 18,
                            fontFamily: 'Poppins',
                            color: Colors.grey.shade700,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),

                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      //Password
                      TextField(
                        controller: passwordcontroller,
                        obscureText: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xB6BCD4).withOpacity(0.52),
                          hintText: 'Password',
                          hintStyle: TextStyle(
                            fontSize: 18,
                            fontFamily: 'Poppins',
                            color: Colors.grey.shade700,
                          ),
                          suffixIcon: Icon(Icons.visibility, color: Colors.grey.shade700),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                       Row(
                         children: [
                           Text(
                            'Select your Role',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                           ),
                         ],
                       ),

                       SizedBox(height: 5),

                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 55,
                              child: ElevatedButton(
                                onPressed: ()
                                {
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:  Color(0xFF673AB7),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 0,
                                ),
                                child:  Text(
                                  'Doctor',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),

                           SizedBox(width: 15),

                          Expanded(
                            child: SizedBox(
                              height: 55,
                              child: OutlinedButton(
                                onPressed: () {

                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: const Color(0xFF673AB7), // Text color
                                  side:  BorderSide(color: Color(0xFF673AB7), width: 1.5), // Border color
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Parent',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                       SizedBox(height: 30),

                      Center(
                        child: SizedBox(
                          width: double.infinity,
                          height: 55,
                          child:
                          ElevatedButton(
                            onPressed: ()  async{
                              try{
                                await FirebaseAuth.instance.signInWithEmailAndPassword(email: emailcontroller.text.trim(), password: passwordcontroller.text.trim(),);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Login successfully'))
                                );
                              }catch(e){
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(e.toString()))
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF9C66F9),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),

                            child: const Text(
                              'Login',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),



                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Forget Password?',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),


                      const SizedBox(height: 50),



                      SizedBox(height: 40),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Don’t have an account? ",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                              fontFamily: 'ABeeZee',
                            ),
                            children: [
                              TextSpan(
                                text: "Register Now",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: Color(0xFF673AB7),
                                  fontFamily: 'ABeeZee',
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) =>  SignUp()),
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),




              ],
            ),
          ),
        ],
      ),
    );
  }
}
