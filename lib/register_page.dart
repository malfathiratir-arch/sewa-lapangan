import 'package:flutter/material.dart';
import 'package:project_flutter_login/widgets/page/home_page.dart';
import 'package:project_flutter_login/widgets/button.dart';
import 'package:project_flutter_login/widgets/form.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailContoller = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Login here",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "welcome back you've been missed!",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 25),
            CustomTextForm(
              hintText: "Email",
              controller: emailContoller,
            ),
            const SizedBox(height: 10),
            CustomTextForm(
              hintText: "Username",
              controller: usernameController,
            ),
            const SizedBox(height: 10),
            CustomTextForm(
              hintText: "password",
              controller: passwordController,
              isPassword: true,
            ),
            const SizedBox(height: 20),

            CustomButton(
              textButton: "Register",
              onPressedButton: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomePage(
                      emailUser: emailContoller.text,
                      userName: usernameController.text,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}