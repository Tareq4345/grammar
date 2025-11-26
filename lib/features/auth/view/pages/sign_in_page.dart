import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grammar_test/core/routes/app_routes.dart';
import 'package:grammar_test/core/themes/app_color.dart';
import 'package:grammar_test/core/themes/app_text_styles.dart';
import 'package:grammar_test/core/widgets/custom_button.dart';
import 'package:grammar_test/core/widgets/custom_textfield.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

 

  void _onSignIn() {
    if (_formKey.currentState!.validate()) {}
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 50),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                Text(
                  "Grammix",
                  style: AppTextStyles.heading1(
                      color: AppColor.primaryColor,
                      fontSize: 50,
                      fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 100),
                  CustomTextField(
                    controller: _emailController,
                    hintText: "Enter Your Email",
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Email is required";
                      } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
            
                  // Password Field
                  CustomTextField(
                    controller: _passwordController,
                    hintText: "Enter Password",
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password is required";
                      } else if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),
                const SizedBox(height: 16),
                CustomButton(text: "Login", onTap: _onSignIn, isLoading: false),
                const SizedBox(height: 20),
                RichText(
                  text: TextSpan(
                    text: "Don't have an Account? ",
                    style: AppTextStyles.body(),
                    children: [
                      TextSpan(
                        text: "Signup here",
                        style: AppTextStyles.body(color: AppColor.primaryColor),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(context).pushNamed(AppRoutes.signup);
                          },
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
