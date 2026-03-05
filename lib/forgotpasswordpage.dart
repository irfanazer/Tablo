import 'package:flutter/material.dart';


class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  static const Color primaryColor = Color(0xFFFFA726);
  static const Color bgColor = Color(0xFF2B2B2B);

  final TextEditingController _controller = TextEditingController();
  bool isLoading = false;

  bool isValidEmail(String input) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(input);
  }

  bool isValidMobile(String input) {
    return RegExp(r'^[0-9]{10}$').hasMatch(input);
  }

  void _submit() {
    final input = _controller.text.trim();

    if (input.isEmpty) {
      _showDialog("Error", "Please enter email or mobile number");
      return;
    }

    if (!isValidEmail(input) && !isValidMobile(input)) {
      _showDialog(
        "Invalid Input",
        "Please enter a valid email or 10-digit mobile number",
      );
      return;
    }

    setState(() => isLoading = true);

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => isLoading = false);
      _showDialog(
        "Success",
        "Check your messages to reset your password.",
        goBack: true,
      );
    });
  }

  void _showDialog(String title, String message, {bool goBack = false}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: bgColor,
        title: Text(title, style: const TextStyle(color: primaryColor)),
        content: Text(message, style: const TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              if (goBack) Navigator.pop(context);
            },
            child: const Text("OK", style: TextStyle(color: primaryColor)),
          ),
        ],
      ),
    );
  }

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(28, 40, 28, 200),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Forgot\npassword?",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: "Enter your email or mobile number",
                hintStyle: TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "* We will send you a message to reset your password",
              style: TextStyle(color: Colors.redAccent, fontSize: 12),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.black)
                    : const Text(
                        "Submit",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
     bottomNavigationBar: Padding(
  padding: const EdgeInsets.only(bottom: 24), 
  child: Image.asset(
    'assets/frame_white.png',
    width: double.infinity,
    fit: BoxFit.cover,
  ),
),

    );
  }
}
