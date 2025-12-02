import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/screens/set_password.dart';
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
   final TextEditingController _pinEditingController = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool _verifyOtpProgress = false;
  String? _email;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Get email from route arguments
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is String) {
      _email = args;
    }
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
                  const SizedBox(
                    height: 68,
                  ),
                  Text(
                    "Pin Verification",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12,),
                  Text('A 6 Digit verification pin has been sent to your \nEmail Adress',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),

                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PinCodeTextField(
                    length: 6,
                    obscureText: false,
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.underline,
                      borderRadius: BorderRadius.circular(5),
                      fieldHeight: 50,
                      fieldWidth: 50,
                      activeFillColor: Colors.grey,
                      selectedColor: Colors.green,
                      inactiveColor: Colors.red,
                    ),
                    animationDuration: Duration(milliseconds: 300),
                    backgroundColor: Colors.transparent,
                    controller: _pinEditingController,
                    onCompleted: (v) {
                      // Auto-verify when PIN is completed
                      if (v.length == 6) {
                        _verifyOtp();
                      }
                    },
                    beforeTextPaste: (text) {
                      //print("Allowing to paste $text");
                      //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                      //but you can show anything you want here, like your pop up saying wrong paste format or etc
                      return true;
                    }, appContext: context,
                  ),
                  const SizedBox(
                    height: 9,
                  ),
                  Visibility(
                    visible: !_verifyOtpProgress,
                    replacement: const Center(child: CircularProgressIndicator()),
                    child: ElevatedButton(
                        onPressed: _OnTapNextButton,
                        child: const Icon(
                          Icons.arrow_circle_right_outlined,
                          color: Colors.white,
                          size: 30,
                        )),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Center(
                    child: Column(
                      children: [
                        RichText(
                            text: TextSpan(
                              text: "Have an Account? ",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                                letterSpacing: 0.4,
                              ),
                              children: [
                                TextSpan(
                                    text: "Sign In",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.green,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = _OnTapSignInButton)
                              ],
                            )),
                      ],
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

   void _OnTapSignInButton(){
     Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);
   }

   void _OnTapNextButton(){
    if (_pinEditingController.text.length == 6) {
      _verifyOtp();
    } else {
      ShowSnackBar(context, "Please enter 6-digit verification code");
    }
   }

   Future<void> _verifyOtp() async {
     if (_email == null || _email!.isEmpty) {
       ShowSnackBar(context, "Email not found. Please start over.");
       return;
     }

     final otp = _pinEditingController.text.trim();
     if (otp.length != 6) {
       ShowSnackBar(context, "Please enter 6-digit verification code");
       return;
     }

     setState(() => _verifyOtpProgress = true);

     final response = await NetworkCaller.getRequest(
       url: Urls.recoverVerifyOtpUrl(_email!, otp),
     );

     setState(() => _verifyOtpProgress = false);

     if (response.isSuccess) {
       if (mounted) {
         ShowSnackBar(context, "OTP verified successfully");
         Navigator.pushNamed(
           context,
           SetPassword.name,
           arguments: {
             'email': _email!,
             'otp': otp
           },
         );
       }
     } else {
       if (mounted) {
         ShowSnackBar(context, response.errorMessage ?? "Invalid OTP. Please try again.");
       }
     }
   }


}

