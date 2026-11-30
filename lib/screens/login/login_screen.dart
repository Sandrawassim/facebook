import 'package:facebook/core/app_colors.dart';
import 'package:facebook/screens/MainScreen/mainscreen.dart';
import 'package:facebook/screens/login/widgets/app_button.dart';
import 'package:facebook/screens/login/widgets/app_text_field.dart' show AppTextField;
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _key,
          child: Padding(
            padding: .only(top: size.height * 0.07, left: 20, right: 20, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.facebook,
                  color: AppColors.darkblue,
                  size: 100,
                ),
                SizedBox(height: size.height * .035),
                AppTextField(
                  hintText: "Mobile Number or Email Address",
                  controller: emailController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Email is required";
                    }

                    final bool emailValid = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(val);
                    if (!emailValid) {
                      return "Invalid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 24),
                AppTextField(
                  hintText: "Enter your password",
                  controller: passwordController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Password is required";
                    }
                    if (val.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                  isPassword: true,
                ),
                SizedBox(height: size.height * .05),
                AppButton(
                  backgroundColor: AppColors.darkblue,
                  textColor: AppColors.white,
                  text: "Login",
                  onPressed: () {
                    if (_key.currentState!.validate()) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => MainScreen()),
                      );
                    }
                  },
                ),
                SizedBox(height: 24),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forget Password ?",
                    style: TextStyle(
                      color: AppColors.gray,
                      fontSize: 16,
                    ),
                  ),
                ),
                Spacer(),
                AppButton(
                  textColor: AppColors.darkblue,
                  borderColor: AppColors.darkblue,
                  text: "Create Account",
                  onPressed: () {},
                ),
                SizedBox(height: 16),
                Image.asset("assets/images/Meta Logo.png", height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}