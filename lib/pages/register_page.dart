import 'package:flutter/material.dart';
import '../components/my_button.dart';
import '../components/my_textfield.dart';
import '../services/auth/auth_service.dart';

class RegisterPage extends StatelessWidget {
  // TODO email and pw text controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final TextEditingController _confirmPwController = TextEditingController();

  // TODO tap to go to register page
  final void Function()? onTap;

  RegisterPage({super.key, this.onTap});

  // TODO register method
  void register(BuildContext context) {
    // TODO get auth service
    final _auth = AuthService();

    // TODO password match -> create user
    if (_pwController.text == _confirmPwController.text) {
      try {
        _auth.signInWithEmailPassword(
          _emailController.text,
          _pwController.text,
        );
      } catch (e) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(title: Text(e.toString())),
        );
      }
    }

    // TODO passwords don't match -> tell user to fix
    else {
      showDialog(
        context: context,
          builder: (context) => const AlertDialog(
            title: Text("Passwords don't match!"),
          ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme
          .of(context)
          .colorScheme
          .background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TODO logo
            Icon(
              Icons.message,
              size: 60,
              color: Theme
                  .of(context)
                  .colorScheme
                  .primary,
            ),

            const SizedBox(height: 50),

            // TODO welcome back message
            Text(
              "Let's create an account for you",
              style: TextStyle(
                color: Theme
                    .of(context)
                    .colorScheme
                    .primary,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 25),

            // TODO email textfield
            MyTextField(
              hintText: 'Email',
              obscureText: false,
              controller: _emailController,
            ),

            const SizedBox(height: 10),

            // TODO pw textfield
            MyTextField(
              hintText: 'Password',
              obscureText: true,
              controller: _pwController,
            ),

            const SizedBox(height: 10),

            // TODO confirm pw textfield
            MyTextField(
              hintText: 'Confirm password',
              obscureText: true,
              controller: _confirmPwController,
            ),

            const SizedBox(height: 25),

            // TODO login button
            MyButton(text: "Register", onTap: () => register(context)),

            const SizedBox(height: 25),

            // TODO register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(
                    color: Theme
                        .of(context)
                        .colorScheme
                        .primary,
                  ),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Login now",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
