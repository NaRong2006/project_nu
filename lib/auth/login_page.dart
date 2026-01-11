import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:project_nu/auth/register_page.dart';
import 'package:project_nu/layout/main_page.dart';
import 'package:project_nu/utils/app_text_style.dart';
import 'package:iconly/iconly.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool rememberMe = false;
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFCF8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 40),

              // LOGO
              Image.asset(
                'assets/logo/logo.png',
                width: 140,
                height: 140,
              ),

              const SizedBox(height: 20),

              // TITLE
              Text("Welcome Back", style: AppTextStyle.h1),
              const SizedBox(height: 8),
              Text("Login to continue", style: AppTextStyle.bodyMedium),

              const SizedBox(height: 32),

              // EMAIL
              _inputField(
                label: "Email",
                icon: IconlyLight.message,
              ),

              const SizedBox(height: 20),

              // PASSWORD
              _inputField(
                label: "Password",
                icon: IconlyLight.lock,
                obscure: obscureText,
                suffix: IconButton(
                  icon: Icon(
                    obscureText
                        ? IconlyLight.show
                        : IconlyLight.hide,
                  ),
                  onPressed: () {
                    setState(() {
                      obscureText = !obscureText;
                    });
                  },
                ),
              ),

              const SizedBox(height: 16),

              // REMEMBER & FORGOT
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        activeColor: Colors.black,
                        onChanged: (value) {
                          setState(() {
                            rememberMe = value!;
                          });
                        },
                      ),
                      Text("Remember me", style: AppTextStyle.bodySmall),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot Password?",
                      style: AppTextStyle.bodySmall,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // LOGIN BUTTON
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainPage(),));
                  },
                  child: Text("Login", style: AppTextStyle.button),
                ),
              ),

              const SizedBox(height: 30),

              // DIVIDER
              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text("OR", style: AppTextStyle.bodySmall),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 24),

              // SOCIAL LOGIN
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialButton('assets/images/google.png'),
                  const SizedBox(width: 20),
                  _socialButton('assets/images/facebook.png'),
                ],
              ),

              const SizedBox(height: 30),

              // REGISTER
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ",
                      style: AppTextStyle.bodyMedium),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => RegisterPage(),));
                    },
                    child: Text(
                      "Sign Up",
                      style: AppTextStyle.label,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ===== INPUT FIELD =====
  Widget _inputField({
    required String label,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: label,
          labelStyle: AppTextStyle.bodySmall,
          prefixIcon: Icon(icon),
          suffixIcon: suffix,
          contentPadding:
          const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }

  // ===== SOCIAL BUTTON =====
  Widget _socialButton(String image) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
          ),
        ],
      ),
      child: Image.asset(image, width: 28),
    );
  }
}
