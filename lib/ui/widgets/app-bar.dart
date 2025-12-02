import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:taskmanager/Data/models/user_model.dart';
import 'package:taskmanager/ui/controllers/auth_controllers.dart';
import 'package:taskmanager/ui/screens/Update_profile.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';

class TM_Appbar extends StatefulWidget implements PreferredSizeWidget {
  const TM_Appbar({super.key});

  @override
  State<TM_Appbar> createState() => _TM_AppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _TM_AppbarState extends State<TM_Appbar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.green,
      title: Row(
        children: [
          GestureDetector(
            onTap: _onTapAppBar,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage:
                  AuthController.usermodel?.photo == null
                      ? null
                      : MemoryImage(
                    base64Decode(AuthController.usermodel!.photo!),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Text(
                      '${AuthController.usermodel!.firstName} ${AuthController.usermodel!.lastName}' ,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      AuthController.usermodel!.email,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w200,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: _onTapLogOut,
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _onTapAppBar() {
    if(ModalRoute.of(context)?.settings.name != UpdateProfile.name){
      Navigator.pushNamed(context, UpdateProfile.name);
    }
  }

  void _onTapLogOut() async {
    await AuthController.ClearData();
    Navigator.pushNamedAndRemoveUntil(
      context,
      SignInScreen.name,
          (predicate) => false,
    );
  }
}
