import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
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
  final TextEditingController _passwordEditingController = TextEditingController();

  final TextEditingController _repassEditingController = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool _resetPasswordProgress = false;
  String? _email;
  String? _otp;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)?.settings.arguments;

    if (args != null && args is Map) {
      _email = args['email'];
      _otp = args['otp'];
    }
    else if (args is String) {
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
                  SizedBox(
                    height: 68,
                  ),
                  Text(
                    "Set Password",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12,),
                  Text('Minimum Length of the password is 6 Character \nwith of letter and number Combination',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(
                    height: 24,
                  ),
                  TextFormField(
                    controller: _passwordEditingController,
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: 'password',
                    ),
                    validator: (value){
                      if(value==null || value.isEmpty ){
                        return 'please enter a Password';
                      }
                      else if(value.length<6){
                        return 'Password Length must be grater then 6';
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 14,
                  ),
                  TextFormField(
                    controller: _repassEditingController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Confirm Password',
                    ),
                    validator: (value){
                      if(value==null || value.isEmpty ){
                        return 'please type same Password';
                      }
                      else if(value!=_passwordEditingController.text){
                        return "Passoword Didn't match,try again";
                      }
                      else return null;

                    },
                  ),
                  SizedBox(
                    height: 9,
                  ),
                  Visibility(
                    visible: !_resetPasswordProgress,
                    replacement: const Center(child: CircularProgressIndicator()),
                    child: ElevatedButton(
                        onPressed: _OnTapNextButton,
                        child: Icon(
                          Icons.arrow_circle_right_outlined,
                          color: Colors.white,
                          size: 30,
                        )),
                  ),
                  SizedBox(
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
  @override
  void dispose() {
    _passwordEditingController.dispose();
    _repassEditingController.dispose();
    super.dispose();
  }

  void _OnTapSignInButton(){
    Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);
  }
  
  void _OnTapNextButton(){
    if (_formkey.currentState!.validate()) {
      _resetPassword();
    }
  }

  Future<void> _resetPassword() async {
    if (_email == null || _email!.isEmpty) {
      ShowSnackBar(context, "Email not found. Please start over.");
      Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (route) => false);
      return;
    }

    setState(() => _resetPasswordProgress = true);

    final Map<String, String> requestBody = {
      "email": _email!,
      "OTP": _otp!,
      "password": _passwordEditingController.text.trim(),
    };

    final response = await NetworkCaller.postRequest(
      url: Urls.recoverResetPasswordUrl,
      body: requestBody,
    );

    setState(() => _resetPasswordProgress = false);

    if (response.isSuccess) {
      if (mounted) {
        ShowSnackBar(context, "Password reset successfully");
        Navigator.pushNamedAndRemoveUntil(
          context,
          SignInScreen.name,
          (route) => false,
        );
      }
    } else {
      if (mounted) {
        ShowSnackBar(context, response.errorMessage ?? "Failed to reset password");
      }
    }
  }
}
