import 'package:flutter/material.dart';
import 'homepage.dart'; 
import 'forgotpasswordpage.dart';
 

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  static const Color primaryColor = Color(0xFFFFA726);
  static const Color bgColor = Color(0xFF2B2B2B);

  final emailPhoneController = TextEditingController();

  final List<TextEditingController> otpControllers =
      List.generate(4, (_) => TextEditingController());

  final List<FocusNode> focusNodes =
      List.generate(4, (_) => FocusNode());

  bool isOtpValid = false;
  bool showOtpError = false;
  bool showInputError = false;

  static const String correctOtp = '1234';

  bool isValidEmail(String value) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(value);
  }

  bool isValidPhone(String value) {
    return RegExp(r'^[0-9]{10}$').hasMatch(value);
  }

  void sendOtp() {
    final input = emailPhoneController.text.trim();

    if (!isValidEmail(input) && !isValidPhone(input)) {
      setState(() => showInputError = true);
      return;
    }

    setState(() => showInputError = false);
  }

  void checkOtpAndSubmit() {
    final otp = otpControllers.map((e) => e.text).join();

    if (otp.length < 4) return;

    if (otp == correctOtp) {
      setState(() {
        isOtpValid = true;
        showOtpError = false;
      });
    } else {
      setState(() {
        isOtpValid = false;
        showOtpError = true;
      });
    }
  }

  void resetOtp() {
    for (final controller in otpControllers) {
      controller.clear();
    }

    setState(() {
      isOtpValid = false;
      showOtpError = false;
    });

    focusNodes.first.requestFocus();
  }

  @override
  void dispose() {
    emailPhoneController.dispose();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
            resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 50, 24, 160),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Center(
                child: Image.asset(
                  'assets/logo.png',
                  width: 120,  
                  height: 80,   
                  fit: BoxFit.contain,
                ),
              ),


                const SizedBox(height: 30),

                RichText(
                  text: const TextSpan(
                    text: 'Welcome Back ',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    children: [
                      TextSpan(
                        text: 'Sign In',
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Email or Phone Number',
                  style: TextStyle(color: primaryColor),
                ),
                const SizedBox(height: 8),

                TextField(
                  controller: emailPhoneController,
                  style: const TextStyle(color: Colors.white),
                  onChanged: (_) {
                    if (showInputError) {
                      setState(() => showInputError = false);
                    }
                  },
                  decoration: const InputDecoration(
                    hintText: 'Enter Your Email or Phone Number',
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder:
                        OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                    focusedBorder:
                        OutlineInputBorder(borderSide: BorderSide(color: primaryColor)),
                  ),
                ),

                if (showInputError)
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Text(
                      'Enter a valid email or 10-digit phone number',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                    ),
                    onPressed: sendOtp,
                    child: const Text(
                      'Send OTP',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Enter OTP Received',
                  style: TextStyle(color: primaryColor),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(4, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: SizedBox(
                          width: 50,
                          height: 55,
                          child: TextField(
                            controller: otpControllers[index],
                            focusNode: focusNodes[index],
                            maxLength: 1,
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(color: Colors.white, fontSize: 18),
                            decoration: const InputDecoration(
                              counterText: '',
                              enabledBorder:
                                  OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                              focusedBorder:
                                  OutlineInputBorder(borderSide: BorderSide(color: primaryColor)),
                            ),
                            onChanged: (value) {
                              if (value.isNotEmpty && index < 3) {
                                focusNodes[index + 1].requestFocus();
                              }
                              checkOtpAndSubmit();
                            },
                          ),
                        ),
                      );
                    }),
                    GestureDetector(
                      onTap: resetOtp,
                      child: Container(
                        height: 55,
                        width: 50,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(Icons.refresh, color: Colors.black),
                      ),
                    ),
                  ],
                ),
                if (showOtpError)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Center(
                      child: Text(
                        'Wrong OTP. Please try again.',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            isOtpValid ? primaryColor : Colors.grey,
                      ),
                      onPressed: isOtpValid
                          ? () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => HomePage(),
                                ),
                              );
                            }
                          : null,
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HomePage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Continue as Guest",
                        style: TextStyle(
                          color: Color.fromARGB(255, 255, 255, 255),
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ForgotPasswordPage(),
                          ),
                        );
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: Color.fromARGB(255, 143, 134, 134),
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),



              ],
            ),
          ),
           
           Positioned(
            top: 20,
            left: 16,
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 25,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 24,
            child: Image.asset(
              'assets/frame_white.png',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
