import 'package:flutter/material.dart';
import 'package:flux_store/global_widgets/reusabletextfield.dart';
import 'package:flux_store/utils/constants/color_constants.dart';
import 'package:flux_store/view/login_scrn/login_scrn.dart';

class RegScrn extends StatelessWidget {
  const RegScrn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 58),
            Text("Create"),
            Text("your account"),
            SizedBox(height: 19),
            Reusabletextfield(fieldText: "Enter your name"),
            SizedBox(height: 16),
            Reusabletextfield(fieldText: "E mail"),
            SizedBox(height: 16),
            Reusabletextfield(fieldText: "Password"),
            SizedBox(height: 16),
            Reusabletextfield(fieldText: "Confirm password"),
            SizedBox(height: 44),
            InkWell(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScrn()),
                );
              },
              child: Container(
                height: 51,
                width: 147,
                decoration: BoxDecoration(
                  color: Color(0xff2D201C),
                  borderRadius: BorderRadius.circular(26.5),
                ),
                child: Center(
                  child: Text(
                    "SIGN UP",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 28),
            Text("Or sign up with"),
          ],
        ),
      ),
    );
  }
}
