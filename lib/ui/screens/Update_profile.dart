import 'dart:convert';
import 'dart:typed_data'; // ✅ Correct import for Uint8List

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskmanager/Data/models/user_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/controllers/auth_controllers.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';
import 'package:taskmanager/ui/widgets/app-bar.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  static const String name = 'Update-Profile';

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  final TextEditingController _emailEditingController = TextEditingController();
  final TextEditingController _firstnameEditingController = TextEditingController();
  final TextEditingController _lastnameEditingController = TextEditingController();
  final TextEditingController _phoneEditingController = TextEditingController();
  final TextEditingController _passwordEditingController = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final ImagePicker _imagePicker = ImagePicker();
  XFile? selectedImage;
  bool _updateProfileInProgress = false;

  @override
  void initState() {
    super.initState();
    _emailEditingController.text = AuthController.usermodel?.email ?? '';
    _firstnameEditingController.text = AuthController.usermodel?.firstName ?? '';
    _lastnameEditingController.text = AuthController.usermodel?.lastName ?? '';
    _phoneEditingController.text = AuthController.usermodel?.mobile ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formkey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    "Update Profile",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  _photoPicker(),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _emailEditingController,
                    textInputAction: TextInputAction.next,
                    enabled: false,
                    decoration: const InputDecoration(
                      hintText: 'Email',
                    ),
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
                  const SizedBox(height: 14),
                  _updateProfileInProgress
                      ? const Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                    onPressed: _onTapNextButton,
                    child: const Icon(
                      Icons.arrow_circle_right_outlined,
                      color: Colors.white,
                      size: 30,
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

  GestureDetector _photoPicker() {
    return GestureDetector(
      onTap: _onTapPhotoPicker,
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 100,
              decoration: const BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
              child: const Center(
                child: Text(
                  'Photo',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 150,
              child: Text(
                selectedImage == null ? 'Select Image' : selectedImage!.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onTapPhotoPicker() async {
    final XFile? pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage;
      });
    }
  }

  void _onTapNextButton() {
    if (_formkey.currentState!.validate()) {
      _updateProfile();
    }
  }

  Future<void> _updateProfile() async {
    setState(() => _updateProfileInProgress = true);

    Uint8List? imageBytes;
    Map<String, String> requestBody = {
      "email": _emailEditingController.text,
      "firstName": _firstnameEditingController.text.trim(),
      "lastName": _lastnameEditingController.text.trim(),
      "mobile": _phoneEditingController.text.trim(),
    };

    if (_passwordEditingController.text.isNotEmpty) {
      requestBody['password'] = _passwordEditingController.text;
    }

    if (selectedImage != null) {
      imageBytes = await selectedImage!.readAsBytes();
      requestBody['photo'] = base64Encode(imageBytes); // ✅ fixed
    }

    final response = await NetworkCaller.postRequest(
      url: Urls.updateProfileUrl,
      body: requestBody,
    );

    setState(() => _updateProfileInProgress = false);

    if (response.isSuccess) {
      final updatedUser = UserModel(
        id: AuthController.usermodel!.id,
        email: _emailEditingController.text,
        firstName: _firstnameEditingController.text.trim(),
        lastName: _lastnameEditingController.text.trim(),
        mobile: _phoneEditingController.text.trim(),
        photo: imageBytes == null
            ? AuthController.usermodel?.photo
            : base64Encode(imageBytes),
      );

      await AuthController.updateUserData(updatedUser);
      _passwordEditingController.clear();

      if (mounted) ShowSnackBar(context, 'Profile updated successfully!');
    } else {
      if (mounted) ShowSnackBar(context, response.errorMessage ?? 'Update failed');
    }
  }

  @override
  void dispose() {
    _emailEditingController.dispose();
    _firstnameEditingController.dispose();
    _lastnameEditingController.dispose();
    _phoneEditingController.dispose();
    _passwordEditingController.dispose();
    super.dispose();
  }
}
