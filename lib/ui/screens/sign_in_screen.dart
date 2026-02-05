import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:taskmanager/ui/controllers/Sign_in_controller.dart';
import 'package:taskmanager/ui/screens/bottom_nav_bar.dart';
import 'package:taskmanager/ui/screens/emailinput.dart';
import 'package:taskmanager/ui/screens/joinwithus.dart';
import 'package:taskmanager/ui/widgets/background_image.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  static const String name = 'Sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailEditingController = TextEditingController();
  final TextEditingController _passwordEditingController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final SignInController _signInController = SignInController();

  @override
  void dispose() {
    _emailEditingController.dispose();
    _passwordEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: BackgroundImage(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: screenSize.width * 0.06,
              vertical: screenSize.height * 0.04,
            ),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: screenSize.height * 0.08),
                  Center(
                    child: Text(
                      "Get Started With Us",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: screenSize.height * 0.05),
                  _buildEmailField(),
                  SizedBox(height: screenSize.height * 0.02),
                  _buildPasswordField(),
                  SizedBox(height: screenSize.height * 0.025),
                  _buildSignInButton(),
                  SizedBox(height: screenSize.height * 0.03),
                  _buildBottomLinks(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------- Widgets ----------------------

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailEditingController,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        hintText: 'Email',
        prefixIcon: Icon(Icons.email_outlined),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        const pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
        final regex = RegExp(pattern);
        if (!regex.hasMatch(value)) {
          return 'Enter a valid email';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordEditingController,
      obscureText: true,
      decoration: const InputDecoration(
        hintText: 'Password',
        prefixIcon: Icon(Icons.lock_outline),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter a password';
        } else if (value.length < 6) {
          return 'Password length must be greater than 6';
        }
        return null;
      },
    );
  }

  Widget _buildSignInButton() {
    return Center(
      child: GetBuilder(
          init: _signInController,
          builder: (controller) {
            return Visibility(
              visible: controller.inProgress == false,
              replacement: const CircularProgressIndicator(),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(
                    Icons.arrow_circle_right_outlined,
                    color: Colors.white,
                    size: 26,
                  ),
                  label: const Text(
                    "Sign In",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _onTapSignInButton,
                ),
              ),
            );
          }),
    );
  }

  Widget _buildBottomLinks(BuildContext context) {
    return Center(
      child: Column(
        children: [
          TextButton(
            onPressed: _onTapForgotPasswordButton,
            child: const Text(
              "Forgot Password?",
              style: TextStyle(fontSize: 14),
            ),
          ),
          RichText(
            text: TextSpan(
              text: "Don't have an account? ",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
                fontSize: 14,
              ),
              children: [
                TextSpan(
                  text: "Sign Up",
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w700,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = _onTapSignUpButton,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------- Logic ----------------------
  Future<void> _signIn() async {
    final bool isSuccess = await _signInController.signIn(_emailEditingController.text.trim(), _passwordEditingController.text);
    if(isSuccess){
      Get.offAllNamed(BottomNavBar.name);
    }else{
      if(mounted) {
        ShowSnackBar(context, _signInController.errormessage!);
      }
    }

  }

  void _onTapSignUpButton() {
    Navigator.pushNamed(context, Joinwithus.name);
  }

  void _onTapForgotPasswordButton() {
    Navigator.pushNamed(context, Emailinput.name);
  }

  void _onTapSignInButton() {
    if (_formKey.currentState!.validate()) {
      _signIn();
    }
  }
}
