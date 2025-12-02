import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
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

  final TextEditingController _firstnameEditingController = TextEditingController();

  final TextEditingController _lastnameEditingController = TextEditingController();

  final TextEditingController _phoneEditingController = TextEditingController();

  final TextEditingController _passwordEditingController = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool signUpInProgress = false;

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
                    "Join With Us",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _emailEditingController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      hintText: 'Email',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter your E-mail';
                      }
                      String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                      RegExp regex = RegExp(pattern);
                      if (!regex.hasMatch(value)) {
                        return 'Enter a valid Email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _firstnameEditingController,
                    decoration: const InputDecoration(
                      hintText: 'First Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your first name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 9),
                  TextFormField(
                    controller: _lastnameEditingController,
                    decoration: const InputDecoration(
                      hintText: 'Last Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your last name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 9),
                  TextFormField(
                    controller: _phoneEditingController,
                    decoration: const InputDecoration(
                      hintText: 'Mobile',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your number';
                      } else if (value.length < 10) {
                        return 'Phone length must be at least 10 digits';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 9),
                  TextFormField(
                    controller: _passwordEditingController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: 'Password',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      } else if (value.length < 6) {
                        return 'Password length must be greater than 6';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 9),
                  Visibility(
                    visible: signUpInProgress == false,
                    replacement: Center(
                      child: CircularProgressIndicator(),
                    ),
                    child: ElevatedButton(
                      onPressed:_onTapSignUpButton,
                      child: const Icon(
                        Icons.arrow_circle_right_outlined,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Column(
                      children: [
                        RichText(
                          text: TextSpan(
                            text: "Have an Account? ",
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              letterSpacing: 0.4,
                            ),
                            children: [
                              TextSpan(
                                text: "Sign in",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.green,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = _onTapSignInButton,
                              ),
                            ],
                          ),
                        ),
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

  void _onTapSignInButton() {
    Navigator.pop(context);
  }

  void _onTapSignUpButton(){
    if(_formkey.currentState!.validate()){
      ///sign in with api
      _signUp();
    }
  }
  Future<void> _signUp() async{
    signUpInProgress = true;
    setState(()  {});
    Map<String,String> requestBody={
      "email":_emailEditingController.text.trim(),
      "firstName":_firstnameEditingController.text.trim(),
      "lastName":_lastnameEditingController.text.trim(),
      "mobile":_phoneEditingController.text.trim(),
      "password":_passwordEditingController.text.trim(),
    };
    NetworkResponse response = await NetworkCaller.postRequest(url: Urls.RegistrationUrl, body: requestBody);
    if(response.isSuccess){
      ShowSnackBar(context, 'Registered Successfully,Please Login');
      clearTextfield();
    }else {
      ShowSnackBar(context, response.errorMessage!);
    }


    signUpInProgress = false;
    setState(() {});
    if (response.isSuccess) {
      clearTextfield();
      ShowSnackBar(context, 'Registration has been success. Please login');
    } else {
      ShowSnackBar(context, response.errorMessage!);
    }
  }
  void clearTextfield(){
    _emailEditingController.clear();
    _firstnameEditingController.clear();
    _lastnameEditingController.clear();
    _phoneEditingController.clear();
    _passwordEditingController.clear();
  }
}
