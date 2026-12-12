import 'package:flutter/material.dart';
import 'package:flutter_assignment1/tasks/profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    UserData userData = UserData(name: 'Ahmed', age: 26);
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(child: Text('Home Screen')),
          ElevatedButton(
            onPressed: () {
              //    Navigator.pushReplacementNamed(context, 'profile_screen');
              Navigator.pushNamed(
                context,
                'profile_screen',
                arguments: UserData(name: 'Ahmed', age: 20),
              );
            },
            child: Icon(Icons.arrow_forward_ios),
          ),
        ],
      ),
    );
  }
}
