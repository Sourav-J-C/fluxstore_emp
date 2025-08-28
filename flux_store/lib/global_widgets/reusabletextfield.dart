import 'package:flutter/material.dart';
import 'package:flux_store/utils/constants/color_constants.dart';

class Reusabletextfield extends StatelessWidget {
  final String fieldText;
  final double bottomPadding;
  const Reusabletextfield({
    super.key,
    required this.fieldText,
    this.bottomPadding = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: fieldText,
          hintStyle: TextStyle(fontSize: 14, color: Colors.black),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: ColorConstants.darkGrey),
          ),
        ),
        onTapOutside: (event) {
          FocusScope.of(context).unfocus();
        },
      ),
    );
  }
}
