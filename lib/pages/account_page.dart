import 'package:flutter/material.dart';
import 'package:surebet/components/my_account_list.dart';
import 'package:surebet/pages/home_page.dart';
import 'package:surebet/services/auth/auth_service.dart';

class AccountPage extends StatelessWidget {
  AccountPage({super.key});

  final user = AuthService().getDisplayName();
  final photoUrl = AuthService().getUserImage();
  final userEmail = AuthService().getEmail();

  final List<Map<String, dynamic>> accountSettingsItems = [
    {
      'mainText': 'Profile Information',
      'subText': 'Edit your name, email, and phone number',
      'onTap': () => print('Navigate to Profile Information'),
    },
    {
      'mainText': 'Change Password',
      'subText': 'Update your login credentials',
      'onTap': () => print('Navigate to Change Password'),
    },
    {
      'mainText': 'Two-Factor Authentication',
      'subText': 'Secure your account with 2FA',
      'onTap': () => print('Navigate to 2FA Settings'),
    },
    {
      'mainText': 'Notification Settings',
      'subText': 'Control app notifications and alerts',
      'onTap': () => print('Navigate to Notification Settings'),
    },
    {
      'mainText': 'Privacy Settings',
      'subText': 'Manage who can see your activity',
      'onTap': () => print('Navigate to Privacy Settings'),
    },
    {
      'mainText': 'Language',
      'subText': 'Select your preferred language',
      'onTap': () => print('Navigate to Language Selection'),
    },
    {
      'mainText': 'Linked Accounts',
      'subText': 'Manage connected social accounts',
      'onTap': () => print('Navigate to Linked Accounts'),
    },
    {
      'mainText': 'Delete Account',
      'subText': 'Permanently remove your account',
      'onTap': () => print('Navigate to Delete Account'),
    },
    {
      'mainText': 'Logout',
      'subText': 'Sign out of your account',
      'onTap': () => print('Logging out'),
    },
  ];

  void backToHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) {
        return HomePage();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Account Page"),
      // ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 25.0,
            vertical: 50.0,
          ),
          child: Column(
            children: [
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.start,
              //   children: [
              //     IconButton(
              //       onPressed: () => backToHome(
              //         context,
              //       ),
              //       icon: Icon(
              //         Icons.arrow_back_ios,
              //         size: 18,
              //       ),
              //     )
              //   ],
              // ),
              CircleAvatar(
                radius: 75,
                backgroundImage: NetworkImage(
                        photoUrl.toString(),
                      ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              Center(
                child: Text(
                  user,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Center(
                child: Text(
                  userEmail,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w200,
                  ),
                ),
              ),
              const SizedBox(
                height: 25.0,
              ),
              Expanded(
                child: ListView.builder(
                    itemCount: accountSettingsItems.length,
                    itemBuilder: (context, index) {
                      final currentElement = accountSettingsItems[index];

                      return MyAccountList(
                        mainText: currentElement["mainText"],
                        subText: currentElement["subText"],
                        onTap: currentElement["onTap"],
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
