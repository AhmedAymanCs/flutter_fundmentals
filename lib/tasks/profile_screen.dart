import 'package:flutter/material.dart';
import 'package:flutter_assignment1/tasks/dashboard_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    UserData userData = ModalRoute.of(context)!.settings.arguments as UserData;
    return Scaffold(
      backgroundColor: Colors.amber,
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(
            child: Text('Name : ${userData.name}\n Age : ${userData.age}'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "dash_screen",
                (_) => false,
              );
            },
            child: Icon(Icons.arrow_back),
          ),
        ],
      ),
    );
  }
}

class UserData {
  final String name;
  final int age;
  UserData({required this.name, required this.age});
}
