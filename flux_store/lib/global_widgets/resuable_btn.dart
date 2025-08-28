import 'package:flutter/material.dart';
import 'package:flux_store/view/intro_scrn/intro1_scrn.dart';

class reusable_btn extends StatelessWidget {
  final String name;
  final void Function() onTap;
  const reusable_btn({super.key, required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 53, vertical: 15),

        // width: 193,
        // height: 53,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0XffFFFFFF), width: 1.18),
          color: Color(0XffFFFFFF).withAlpha(100),
          borderRadius: BorderRadius.circular(29.5),
        ),
        child: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Color(0XffFFFFFF),
          ),
        ),
      ),
    );
  }
}
