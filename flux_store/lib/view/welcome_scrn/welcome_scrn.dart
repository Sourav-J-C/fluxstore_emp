import 'package:flutter/material.dart';
import 'package:flux_store/global_widgets/resuable_btn.dart';
import 'package:flux_store/utils/constants/image_constants.dart';
import 'package:flux_store/view/intro_scrn/intro1_scrn.dart';

class WelcomeScrn extends StatelessWidget {
  const WelcomeScrn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              colorFilter: ColorFilter.mode(
                Colors.black.withAlpha(150),
                BlendMode.darken,
              ),
              fit: BoxFit.cover,
              image: AssetImage(ImageConstants.welcomeBg),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "WELCOME TO GEMSTORE",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "The home of fashionista",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 67),
              reusable_btn(
                name: "Get Started",
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Intro1Scrn()),
                  );
                },
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
