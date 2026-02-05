import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/set_password_controller.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';
import 'package:taskmanager/ui/widgets/background_image.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class SetPassword extends StatefulWidget {
  SetPassword({super.key});

  static const String name = 'Set-Password';

  @override
  State<SetPassword> createState() => _SetPasswordState();
}

class _SetPasswordState extends State<SetPassword> {
  final TextEditingController _passwordEditingController =
  TextEditingController();
  final TextEditingController _repassEditingController =
  TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  final SetPasswordController _controller =
  Get.put(SetPasswordController());

  String? _email;
  String? _otp;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = Get.arguments;

    if (args != null && args is Map) {
      _email = args['email'];
      _otp = args['otp'];
    }
  }

  @override
  void dispose() {
    _passwordEditingController.dispose();
    _repassEditingController.dispose();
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
                  Text(
                    "Set Password",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Minimum Length of the password is 6 Character\nwith letter and number Combination',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _passwordEditingController,
                    obscureText: true,
                    decoration:
                    const InputDecoration(hintText: 'Password'),
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 14),

                  TextFormField(
                    controller: _repassEditingController,
                    obscureText: true,
                    decoration: const InputDecoration(
                        hintText: 'Confirm Password'),
                    validator: (value) {
                      if (value != _passwordEditingController.text) {
                        return "Passwords don't match";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 9),

                  GetBuilder<SetPasswordController>(
                    builder: (controller) {
                      return Visibility(
                        visible: !controller.isLoading,
                        replacement:
                        const Center(child: CircularProgressIndicator()),
                        child: ElevatedButton(
                          onPressed: _onTapNextButton,
                          child: const Icon(
                              Icons.arrow_circle_right_outlined),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Have an Account? ",
                        style:
                        const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style: const TextStyle(color: Colors.green),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.offAllNamed(SignInScreen.name);
                              },
                          )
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

  void _onTapNextButton() async {
    if (!_formkey.currentState!.validate()) return;

    if (_email == null || _otp == null) {
      ShowSnackBar(context, "Invalid session. Please start over.");
      Get.offAllNamed(SignInScreen.name);
      return;
    }

    final success = await _controller.resetPassword(
      email: _email!,
      otp: _otp!,
      password: _passwordEditingController.text.trim(),
    );

    if (!success && _controller.errorMessage != null) {
      ShowSnackBar(context, _controller.errorMessage!);
    }
  }
}
