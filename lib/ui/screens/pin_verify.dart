import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taskmanager/ui/controllers/pin_verify_controller.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';
import 'package:taskmanager/ui/widgets/background_image.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class PinVerify extends StatefulWidget {
  const PinVerify({super.key});

  static const String name = 'Pin-Verify';

  @override
  State<PinVerify> createState() => _PinVerifyState();
}

class _PinVerifyState extends State<PinVerify> {
  final TextEditingController _pinEditingController =
  TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  final PinVerifyController _controller =
  Get.put(PinVerifyController());

  String? _email;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = Get.arguments;
    if (args is String) {
      _email = args;
    }
  }

  @override
  void dispose() {
    _pinEditingController.dispose();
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 68),
                  Text(
                    "Pin Verification",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'A 6 Digit verification pin has been sent to your\nEmail Address',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 24),

                  PinCodeTextField(
                    appContext: context,
                    length: 6,
                    controller: _pinEditingController,
                    animationType: AnimationType.fade,
                    onCompleted: (v) {
                      if (v.length == 6) _verifyOtp();
                    },
                  ),

                  const SizedBox(height: 9),

                  GetBuilder<PinVerifyController>(
                    builder: (controller) {
                      return Visibility(
                        visible: !controller.isLoading,
                        replacement:
                        const Center(child: CircularProgressIndicator()),
                        child: ElevatedButton(
                          onPressed: _verifyOtp,
                          child: const Icon(
                            Icons.arrow_circle_right_outlined,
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
                        style: const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style:
                            const TextStyle(color: Colors.green),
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

  void _verifyOtp() async {
    if (_email == null) {
      ShowSnackBar(context, "Email not found. Please start over.");
      return;
    }

    final otp = _pinEditingController.text.trim();

    if (otp.length != 6) {
      ShowSnackBar(context, "Please enter 6-digit verification code");
      return;
    }

    final success = await _controller.verifyOtp(_email!, otp);

    if (!success && _controller.errorMessage != null) {
      ShowSnackBar(context, _controller.errorMessage!);
    }
  }
}
