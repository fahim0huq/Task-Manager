import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/join_with_us_controller.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';
import 'package:taskmanager/ui/widgets/background_image.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class Joinwithus extends StatefulWidget {
  Joinwithus({super.key});

  static const String name = 'Join-With-Us';

  @override
  State<Joinwithus> createState() => _JoinwithusState();
}

class _JoinwithusState extends State<Joinwithus> {
  final TextEditingController _emailEditingController = TextEditingController();
  final TextEditingController _firstnameEditingController =
  TextEditingController();
  final TextEditingController _lastnameEditingController =
  TextEditingController();
  final TextEditingController _phoneEditingController = TextEditingController();
  final TextEditingController _passwordEditingController =
  TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  final JoinWithUsController _controller =
  Get.put(JoinWithUsController());

  @override
  void dispose() {
    _emailEditingController.dispose();
    _firstnameEditingController.dispose();
    _lastnameEditingController.dispose();
    _phoneEditingController.dispose();
    _passwordEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImage(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formkey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 68),
                  Text("Join With Us",
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 24),

                  _emailField(),
                  _firstNameField(),
                  _lastNameField(),
                  _phoneField(),
                  _passwordField(),

                  const SizedBox(height: 9),

                  GetBuilder<JoinWithUsController>(
                    builder: (controller) {
                      return Visibility(
                        visible: !controller.isLoading,
                        replacement:
                        const Center(child: CircularProgressIndicator()),
                        child: ElevatedButton(
                          onPressed: _onTapSignUpButton,
                          child: const Icon(Icons.arrow_circle_right_outlined),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Have an Account? ",
                        style: const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Sign in",
                            style: const TextStyle(color: Colors.green),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.offAllNamed(SignInScreen.name);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignUpButton() async {
    if (!_formkey.currentState!.validate()) return;

    final success = await _controller.signUp({
      "email": _emailEditingController.text.trim(),
      "firstName": _firstnameEditingController.text.trim(),
      "lastName": _lastnameEditingController.text.trim(),
      "mobile": _phoneEditingController.text.trim(),
      "password": _passwordEditingController.text.trim(),
    });

    if (success) {
      clearTextfield();
      ShowSnackBar(context, 'Registered Successfully, Please Login');
      Get.offAllNamed(SignInScreen.name);
    } else if (_controller.errorMessage != null) {
      ShowSnackBar(context, _controller.errorMessage!);
    }
  }

  void clearTextfield() {
    _emailEditingController.clear();
    _firstnameEditingController.clear();
    _lastnameEditingController.clear();
    _phoneEditingController.clear();
    _passwordEditingController.clear();
  }

  Widget _emailField() => TextFormField(
    controller: _emailEditingController,
    decoration: const InputDecoration(hintText: 'Email'),
    validator: (v) =>
    v == null || v.isEmpty ? 'Enter email' : null,
  );

  Widget _firstNameField() => TextFormField(
    controller: _firstnameEditingController,
    decoration: const InputDecoration(hintText: 'First Name'),
    validator: (v) =>
    v == null || v.isEmpty ? 'Enter first name' : null,
  );

  Widget _lastNameField() => TextFormField(
    controller: _lastnameEditingController,
    decoration: const InputDecoration(hintText: 'Last Name'),
    validator: (v) =>
    v == null || v.isEmpty ? 'Enter last name' : null,
  );

  Widget _phoneField() => TextFormField(
    controller: _phoneEditingController,
    decoration: const InputDecoration(hintText: 'Mobile'),
    validator: (v) =>
    v == null || v.length < 10 ? 'Enter valid phone' : null,
  );

  Widget _passwordField() => TextFormField(
    controller: _passwordEditingController,
    obscureText: true,
    decoration: const InputDecoration(hintText: 'Password'),
    validator: (v) =>
    v == null || v.length < 6 ? 'Min 6 chars' : null,
  );
}
