import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskmanager/ui/controllers/update_profile_controller.dart';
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
  final TextEditingController _firstnameEditingController =
  TextEditingController();
  final TextEditingController _lastnameEditingController =
  TextEditingController();
  final TextEditingController _phoneEditingController =
  TextEditingController();
  final TextEditingController _passwordEditingController =
  TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  final ImagePicker _picker = ImagePicker();
  XFile? selectedImage;

  final UpdateProfileController _controller =
  Get.put(UpdateProfileController());

  @override
  void initState() {
    super.initState();
    _emailEditingController.text = AuthController.usermodel?.email ?? '';
    _firstnameEditingController.text =
        AuthController.usermodel?.firstName ?? '';
    _lastnameEditingController.text =
        AuthController.usermodel?.lastName ?? '';
    _phoneEditingController.text =
        AuthController.usermodel?.mobile ?? '';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Form(
            key: _formkey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Text("Update Profile",
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 24),

                _photoPicker(),

                const SizedBox(height: 14),

                TextFormField(
                  controller: _emailEditingController,
                  enabled: false,
                  decoration: const InputDecoration(hintText: 'Email'),
                ),

                _textField(_firstnameEditingController, 'First Name'),
                _textField(_lastnameEditingController, 'Last Name'),
                _textField(_phoneEditingController, 'Mobile'),

                TextFormField(
                  controller: _passwordEditingController,
                  obscureText: true,
                  decoration: const InputDecoration(hintText: 'Password'),
                ),

                const SizedBox(height: 14),

                GetBuilder<UpdateProfileController>(
                  builder: (controller) {
                    return controller.isLoading
                        ? const Center(
                        child: CircularProgressIndicator())
                        : ElevatedButton(
                      onPressed: _onTapNextButton,
                      child: const Icon(
                          Icons.arrow_circle_right_outlined),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _textField(TextEditingController c, String hint) {
    return Padding(
      padding: const EdgeInsets.only(top: 9),
      child: TextFormField(
        controller: c,
        decoration: InputDecoration(hintText: hint),
        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
      ),
    );
  }

  GestureDetector _photoPicker() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 60,
        width: double.infinity,
        color: Colors.white,
        child: Row(
          children: [
            Container(
              width: 100,
              color: Colors.grey,
              child: const Center(child: Text('Photo')),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                selectedImage == null
                    ? 'Select Image'
                    : selectedImage!.name,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final img =
    await _picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() => selectedImage = img);
    }
  }

  void _onTapNextButton() async {
    if (!_formkey.currentState!.validate()) return;

    Uint8List? bytes;
    if (selectedImage != null) {
      bytes = await selectedImage!.readAsBytes();
    }

    final success = await _controller.updateProfile(
      email: _emailEditingController.text,
      firstName: _firstnameEditingController.text.trim(),
      lastName: _lastnameEditingController.text.trim(),
      mobile: _phoneEditingController.text.trim(),
      password: _passwordEditingController.text.trim(),
      imageBytes: bytes,
    );

    if (success) {
      _passwordEditingController.clear();
      ShowSnackBar(context, 'Profile updated successfully!');
    } else if (_controller.errorMessage != null) {
      ShowSnackBar(context, _controller.errorMessage!);
    }
  }
}
