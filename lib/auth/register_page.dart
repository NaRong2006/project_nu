import 'package:flutter/material.dart';
import 'package:project_nu/auth/login_page.dart';
import 'package:project_nu/utils/app_text_style.dart';
import 'package:iconly/iconly.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool obscurePassword = true;
  bool obscureConfirm = true;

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

              const SizedBox(height: 30),

              // LOGO
              Image.asset(
                'assets/logo/logo.png',
                width: 120,
                height: 120,
              ),

              const SizedBox(height: 20),

              // TITLE
              Text("Create Account", style: AppTextStyle.h1),
              const SizedBox(height: 8),
              Text(
                "Sign up to get started",
                style: AppTextStyle.bodyMedium,
              ),

              const SizedBox(height: 30),

              // FULL NAME
              _inputField(
                label: "Full Name",
                icon: IconlyLight.profile,
              ),

              const SizedBox(height: 18),

              // EMAIL
              _inputField(
                label: "Email",
                icon: IconlyLight.message,
              ),

              const SizedBox(height: 18),

              // PASSWORD
              _inputField(
                label: "Password",
                icon: IconlyLight.lock,
                obscure: obscurePassword,
                suffix: IconButton(
                  icon: Icon(
                    obscurePassword
                        ? IconlyLight.show
                        : IconlyLight.hide,
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                ),
              ),

              const SizedBox(height: 18),

              // CONFIRM PASSWORD
              _inputField(
                label: "Confirm Password",
                icon: IconlyLight.lock,
                obscure: obscureConfirm,
                suffix: IconButton(
                  icon: Icon(
                    obscureConfirm
                        ? IconlyLight.show
                        : IconlyLight.hide,
                  ),
                  onPressed: () {
                    setState(() {
                      obscureConfirm = !obscureConfirm;
                    });
                  },
                ),
              ),

              const SizedBox(height: 24),

              // REGISTER BUTTON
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
                  onPressed: () {},
                  child: Text("Sign Up", style: AppTextStyle.button),
                ),
              ),

              const SizedBox(height: 28),

              // DIVIDER
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text("OR", style: AppTextStyle.bodySmall),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 24),

              // SOCIAL REGISTER
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialButton('assets/images/google.png'),
                  const SizedBox(width: 20),
                  _socialButton('assets/images/facebook.png'),
                ],
              ),

              const SizedBox(height: 30),

              // LOGIN LINK
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: AppTextStyle.bodyMedium,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage(),));
                    },
                    child: Text(
                      "Sign In",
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
