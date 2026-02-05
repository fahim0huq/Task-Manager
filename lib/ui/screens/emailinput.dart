import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/email_input_controller.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';
import 'package:taskmanager/ui/widgets/background_image.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class Emailinput extends StatefulWidget {
  Emailinput({super.key});

  static const String name = 'Email-Input';

  @override
  State<Emailinput> createState() => _EmailinputState();
}

class _EmailinputState extends State<Emailinput> {
  final TextEditingController _emailEditingController =
  TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  final EmailInputController _controller =
  Get.put(EmailInputController());

  @override
  void dispose() {
    _emailEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImage(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formkey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 68),
                  Text(
                    "Get Started With us",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'A 6 Digit verification pin will be sent to your\nEmail Address',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _emailEditingController,
                    decoration: const InputDecoration(hintText: 'Email'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      final regex = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      if (!regex.hasMatch(value)) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 14),

                  GetBuilder<EmailInputController>(
                    builder: (controller) {
                      return Visibility(
                        visible: !controller.isLoading,
                        replacement:
                        const Center(child: CircularProgressIndicator()),
                        child: ElevatedButton(
                          onPressed: _onTapNextButton,
                          child: const Icon(
                            Icons.arrow_circle_right_outlined,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Have an Account? ",
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.green,
                            ),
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

    final success = await _controller.sendRecoveryEmail(
      _emailEditingController.text.trim(),
    );

    if (!success && _controller.errorMessage != null) {
      ShowSnackBar(context, _controller.errorMessage!);
    }
  }
}
