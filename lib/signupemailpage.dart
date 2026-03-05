import 'package:flutter/material.dart'; 
import 'homepage.dart'; 
import 'usersession.dart'; 

class SignUpEmailPage extends StatefulWidget {
  const SignUpEmailPage({super.key});

  @override
  State<SignUpEmailPage> createState() => _SignUpEmailPageState();
}

class _SignUpEmailPageState extends State<SignUpEmailPage> {
  final emailController = TextEditingController();
  final nameController = TextEditingController();

  final nameFocus = FocusNode();
  final buttonFocus = FocusNode();

  static const primaryColor = Color(0xFFFFA726);
  static const bgColor = Color(0xFF2B2B2B);

  bool _agreed = false;

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    nameFocus.dispose();
    buttonFocus.dispose();
    super.dispose();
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
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(),
                const SizedBox(height: 30),

                _label('Email address'),
                _input(
                  emailController,
                  'Enter your mail',
                  action: TextInputAction.next,
                  onSubmit: (_) {
                    FocusScope.of(context).requestFocus(nameFocus);
                  },
                ),

                const SizedBox(height: 16),

                _label('Full name'),
                _input(
                  nameController,
                  'Enter your name',
                  focusNode: nameFocus,
                  action: TextInputAction.done,
                  onSubmit: (_) {
                    FocusScope.of(context).requestFocus(buttonFocus);
                  },
                ),

                const SizedBox(height: 16),

                _terms(),

                const SizedBox(height: 30),

                _button(context),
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
              'Let’s get you started',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      );

  Widget _label(String text) =>
      Text(text, style: const TextStyle(color: primaryColor));

  Widget _input(
    TextEditingController c,
    String hint, {
    FocusNode? focusNode,
    TextInputAction? action,
    void Function(String)? onSubmit,
  }) =>
      TextField(
        controller: c,
        focusNode: focusNode,
        textInputAction: action,
        onSubmitted: onSubmit,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          hintStyle: TextStyle(color: Colors.grey),
          enabledBorder:
              OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
          focusedBorder:
              OutlineInputBorder(borderSide: BorderSide(color: primaryColor)),
        ).copyWith(hintText: hint),
      );

  Widget _terms() {
    return Row(
      children: [
        Checkbox(
          value: _agreed,
          activeColor: primaryColor,
          onChanged: (v) => setState(() => _agreed = v ?? false),
        ),
        Expanded(
          child: RichText(
            text: const TextSpan(
              style: TextStyle(color: Colors.white),
              children: [
                TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms & Privacy Policy',
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _button(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          focusNode: buttonFocus,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                _agreed ? primaryColor : primaryColor.withOpacity(0.5),
          ),
          onPressed: _agreed
              ? () {
                  final email = emailController.text.trim();
                  final name = nameController.text.trim();

                  if (!email.contains('@gmail.com')) {
                    _show(context, 'Enter a valid email');
                  } else if (name.length < 6) {
                    _show(context, 'Name must be at least 6 characters');
                  } else {
                    UserSession.fullName = name;
                      UserSession.email = email;
                           UserSession.phone = ''; 
                          UserSession.isLoggedIn = true;
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomePage()),
                    (route) => false,
                  );
                  }
                }
              : null,
          child: const Text(
            'Sign Up',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );

  void _show(BuildContext context, String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }
}                 
