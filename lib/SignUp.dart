import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:vrkido_dashboard/Login.dart';

enum UserRole { Doctor, Parent }

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _signupState();
}

final emailcontroller = TextEditingController();
final passwordcontroller = TextEditingController();
final passwordconfirmationcontroller = TextEditingController();


class _signupState extends State<SignUp> {

  Widget _SocialIcon({required String iconName}) {
    String assetPath = '';

    // Use a switch to map the simple name to the long, specific file path
    switch (iconName) {
      case 'Facebook':
        assetPath = 'assets/images/Facebook-Logo-Circle-Creation-PNG.png';
        break;
      case 'Google':
      // The file name is very long, ensure it's copied exactly:
        assetPath = 'assets/images/png-clipart-google-logo-google-logo-google-home-google-now-google-plus-company-text.png';
        break;
      case 'Apple':
        assetPath = 'assets/images/Apple-Logo-History-1-1155x770.png';
        break;
      default:
      // Fallback path or handle error if an unexpected name is passed
        assetPath = '';
    }

    // The Container for styling (circle border, size)
    return Container(
      width: 80,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
      ),
      // 💥 THIS IS THE ASSET REPLACEMENT 💥
      child: Center(
        // Only attempt to load the image if the path is valid
        child: assetPath.isNotEmpty
            ? Image.asset(
          assetPath, // Use the specific, long path
          width: 70, // Adjust size as needed
          height: 70,
        )
            : const Icon(Icons.error_outline), // Show an error icon if path is missing
      ),
    );
  }

  UserRole? _selectedRole;

  // Define the common role selection color
  final Color roleColor = const Color(0xFF673AB7);
  final Color loginButtonColor = const Color(0xFF9C66F9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              size: 20,
            ),
            onPressed: () {

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) =>  Login()),
              );
              // Navigator.pop(context,
              // MaterialPageRoute(builder: (context) => const Login()));
            },
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(

          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),


              const Text(
                'Welcome !',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4C15B4),
                ),
              ),
              const SizedBox(height: 5),


              const Text(
                'Choose your role then sign in',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 35),


              const Text(
                'Select your Role',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 10),



              Row(
                children: [
                  // DOCTOR BUTTON
                  Expanded(
                    child: SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        // 2. DOCTOR BUTTON LOGIC: Set role to Doctor
                        onPressed: () {
                          setState(() {
                            _selectedRole = UserRole.Doctor;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          // Style is based on selection state
                          backgroundColor: _selectedRole == UserRole.Doctor ? roleColor : Colors.white,
                          foregroundColor: _selectedRole == UserRole.Doctor ? Colors.white : roleColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(
                              color: _selectedRole == UserRole.Doctor ? roleColor : roleColor,
                              width: _selectedRole == UserRole.Doctor ? 0 : 1.5,
                            ),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Doctor',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 15),

                  // PARENT BUTTON
                  Expanded(
                    child: SizedBox(
                      height: 55,
                      child: OutlinedButton(
                        // 3. PARENT BUTTON LOGIC: Set role to Parent
                        onPressed: () {
                          setState(() {
                            _selectedRole = UserRole.Parent;
                          });
                        },
                        // Style is based on selection state
                        style: OutlinedButton.styleFrom(
                          backgroundColor: _selectedRole == UserRole.Parent ? roleColor : Colors.white,
                          foregroundColor: _selectedRole == UserRole.Parent ? Colors.white : roleColor,
                          side:  BorderSide(color: roleColor, width: 1.5),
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

              const SizedBox(height: 25),



              TextField(
                controller: emailcontroller,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  hintText: 'user ID/Email',
                  hintStyle: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade700,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFF673AB7), width: 1.0),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: passwordcontroller,
                obscureText: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  hintText: 'Create Password',
                  hintStyle: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade700,
                  ),
                  suffixIcon: Icon(Icons.remove_red_eye_outlined, color: Colors.grey.shade700), // Eye icon
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFF673AB7), width: 1.0),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: passwordconfirmationcontroller,
                obscureText: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  hintText: 'Confirm Password', // New hint
                  hintStyle: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade700,
                  ),
                  suffixIcon: Icon(Icons.remove_red_eye_outlined, color: Colors.grey.shade700),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFF673AB7), width: 1.0),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: ()  async{


                    // 🌟 4. ENFORCED CHECK BEFORE LOGIN 🌟
                    if (_selectedRole == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please select either Parent or Doctor first.'))
                      );
                      return; // Stop execution if no role is selected
                    }
                    try{
                     await FirebaseAuth.instance.createUserWithEmailAndPassword(email: emailcontroller.text.trim(), password: passwordcontroller.text.trim(), );

                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Account created successfully'))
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
                    'Register',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'OR Sign in with',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SocialIcon(iconName: 'Facebook'),
                  const SizedBox(width: 20),
                  _SocialIcon(iconName: 'Google'),
                ],
              ),

              const SizedBox(height: 50),

            ],
          ),
        ),
      ),
    );
  }
}