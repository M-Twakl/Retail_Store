import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../../../widgets/profile_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  bool isSwitchedChecked=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        title: Text(
          'Profile',
          style: AppTextStyles.kText24Primary
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProfileListTileItem(
                title: 'Edit Profile',
                icon:  Icons.person
            ),
            ProfileListTileItem(
                title: 'Change Password',
                icon:  Icons.key
            ),
            ProfileListTileItem(
                title: 'My Cards',
                icon:  Icons.card_membership
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
              child:
              Text("App Settings",style: AppTextStyles.kText24Primary),
            ),
            SwitchListTile(
              value: isSwitchedChecked,
              onChanged: (value){
              setState(() {
                isSwitchedChecked=value;
              });
            },
              secondary: Icon(Icons.notifications,size: 35,color: AppColors.brownText),
              title: Text('Notifications',style: AppTextStyles.kText22Brown),
              activeTrackColor: AppColors.primaryColor,
              inactiveTrackColor: Colors.grey,
            ),
            ListTile(
          leading: Icon(Icons.language, color: AppColors.brownText,size: 35),
          title: Text(
              "Language",
              style: AppTextStyles.kText22Brown
          ),
          trailing:
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("English",style: AppTextStyles.kText17Brown),
              Icon(Icons.keyboard_arrow_right_sharp)
            ],
          )
        ),
            ProfileListTileItem(
              showArrow: false,
              title: 'Logout',
              icon:  Icons.logout,
            )
          ],
        ),
      ),
    );
  }
}


