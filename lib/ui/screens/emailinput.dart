import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/screens/pin_verify.dart';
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
  final TextEditingController _emailEditingController = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool _sendEmailProgress = false;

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
                    "Get Started With us",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12,),
                  Text('A 6 Digit verification pin will be sent to your \nEmail Adress',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),

                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  TextFormField(
                    controller: _emailEditingController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: 'Email',
                    ),
                    validator: (value){
                      if(value==null|| value.isEmpty){
                        return 'Please Enter you E-mail';
                      }
                      String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                      RegExp regex = RegExp(pattern);
                      if(!regex.hasMatch(value)){
                        return 'enter a valid Email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  const SizedBox(
                    height: 9,
                  ),
                  Visibility(
                    visible: !_sendEmailProgress,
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
    if (_formkey.currentState!.validate()) {
      _sendRecoveryEmail();
    }
  }

  Future<void> _sendRecoveryEmail() async {
    setState(() => _sendEmailProgress = true);

    final email = _emailEditingController.text.trim();
    final response = await NetworkCaller.getRequest(
      url: Urls.recoverVerifyEmailUrl(email),
    );

    setState(() => _sendEmailProgress = false);

    if (response.isSuccess) {
      if (mounted) {
        ShowSnackBar(context, "Verification code sent to your email");
        Navigator.pushNamed(
          context,
          PinVerify.name,
          arguments: email,
        );
      }
    } else {
      if (mounted) {
        ShowSnackBar(context, response.errorMessage ?? "Failed to send verification code");
      }
    }
  }
}
