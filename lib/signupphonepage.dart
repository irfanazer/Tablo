import 'package:flutter/material.dart';
import 'otppage.dart';
import 'usersession.dart';


class SignUpPhonePage extends StatelessWidget {
  SignUpPhonePage({super.key});

  final TextEditingController phoneController = TextEditingController();
  final FocusNode buttonFocus = FocusNode();

  static const Color primaryColor = Color(0xFFFFA726);
  static const Color bgColor = Color(0xFF2B2B2B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
            resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(),
                const SizedBox(height: 30),

                _label('Phone number'),
                _phoneInput(context),

                const SizedBox(height: 30),

                _sendOtpButton(context),
              ],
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

  Widget _title() => Center(
        child: Column(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 80,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            const Text(
              'Enter your phone number',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      );

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: const TextStyle(color: primaryColor),
        ),
      );

  Widget _phoneInput(BuildContext context) {
    return TextField(
      controller: phoneController,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) {
        FocusScope.of(context).requestFocus(buttonFocus);
      },
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '+91',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        hintText: 'Enter your number',
        hintStyle: const TextStyle(color: Colors.grey),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: primaryColor),
        ),
      ),
    );
  }

  Widget _sendOtpButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        focusNode: buttonFocus,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
        ),
        onPressed: () {
          final phone = phoneController.text.trim();

          if (phone.length != 10) {
            _show(context, 'Enter a valid 10-digit phone number');
          } else {
              UserSession.phone = phone;
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const OtpPage()),
          );

          }
        },
        child: const Text(
          'Send OTP',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _show(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
 