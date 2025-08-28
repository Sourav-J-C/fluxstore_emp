import 'package:flutter/material.dart';
import 'package:flux_store/global_widgets/reusabletextfield.dart';

class LoginScrn extends StatelessWidget {
  const LoginScrn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 58),
            Text("Log into"),
            Text("your account"),
            SizedBox(height: 19),
            Reusabletextfield(fieldText: "Email address"),
            SizedBox(height: 16),
            Reusabletextfield(fieldText: "Password"),
            SizedBox(height: 28),
            Text("Forgot Password"),
            SizedBox(height: 44),
            Container(
              height: 51,
              width: 147,
              decoration: BoxDecoration(
                color: Color(0xff2D201C),
                borderRadius: BorderRadius.circular(26.5),
              ),
              child: Center(
                child: Text(
                  "LOG IN",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            Text("or log in with"),
          ],
        ),
      ),
    );
  }
}
