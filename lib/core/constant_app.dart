import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConstantApp {
  static SharedPreferences? sharedPreferences;
  static String lang = "ar";
  static String countryCode = "Ar";

  // function to calculate and return the device width
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // function to calculate and return the device height
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Function to calculate the font size to fit the screen size
  static double getSize(BuildContext context) {
    return isWebMobile
        ? MediaQuery.of(context).size.height / MediaQuery.of(context).size.width
        : MediaQuery.of(context).size.width /
            MediaQuery.of(context).size.height;
  }

  // style text
  static TextStyle textStyle({
    required BuildContext context,
    Color color = Colors.black87,
    double size = 0,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return TextStyle(
      color: color,
      fontSize: size == 0 ? isWebMobile?getSize(context) * 7:getSize(context) * 10 : size,
      fontWeight: fontWeight,
    );
  }

  // Variable for web page opened on mobile or computer screen
  static final isWebMobile = kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);
}
