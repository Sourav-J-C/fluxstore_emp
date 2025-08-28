import 'package:flutter/material.dart';
import 'package:flux_store/global_widgets/resuable_btn.dart';
import 'package:flux_store/utils/constants/color_constants.dart';
import 'package:flux_store/utils/constants/image_constants.dart';
import 'package:flux_store/view/reg_scrn/reg_scrn.dart';

class Intro1Scrn extends StatelessWidget {
  const Intro1Scrn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 55),
              Text(
                "Discover something new",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 17),
              Text(
                "Special new arrivals just for you",
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
              ),
              SizedBox(height: 30),
              Expanded(
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 351,
                        width: double.infinity,
                        color: ColorConstants.darkGrey,
                      ),
                    ),
                    Column(
                      children: [
                        SizedBox(
                          height: 368,
                          width: 261,
                          child: PageView.builder(
                            itemBuilder: (context, index) => Container(
                              alignment: Alignment.bottomCenter,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: ColorConstants.lightGrey,
                              ),
                              child: Image.asset(
                                height: 349,
                                ImageConstants.introImg,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 57),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: List.generate(
                            3,
                            (index) => Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: Color(0XffFFFFFF).withAlpha(100),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 27),
                        // InkWell(
                        //   onTap: () => Navigator.pushReplacement(
                        //     context,
                        //     MaterialPageRoute(
                        //       builder: (context) => Intro1Scrn(),
                        //     ),
                        //   ),
                        //   child: Container(
                        //     padding: EdgeInsets.symmetric(
                        //       horizontal: 53,
                        //       vertical: 15,
                        //     ),

                        //     // width: 193,
                        //     // height: 53,
                        //     decoration: BoxDecoration(
                        //       border: Border.all(
                        //         color: Color(0XffFFFFFF).withAlpha(100),
                        //         width: 1.18,
                        //       ),
                        //       color: Color(0XffFFFFFF).withAlpha(100),
                        //       borderRadius: BorderRadius.circular(29.5),
                        //     ),
                        //     child: Text(
                        //       "Shopping now",
                        //       style: TextStyle(
                        //         fontWeight: FontWeight.bold,
                        //         fontSize: 25,
                        //         color: Color(0XffFFFFFF),
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        reusable_btn(
                          name: "Shop now",
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegScrn(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
