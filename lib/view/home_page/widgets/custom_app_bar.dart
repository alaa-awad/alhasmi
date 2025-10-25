import 'package:flutter/material.dart';
import '../../../core/constant_app.dart';
import 'contact_button.dart';
import 'lanaguage_dropDown.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: ConstantApp.getWidth(context),
        height: ConstantApp.getHeight(context) * 0.1,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            LanguageDropDown(),
            ContactButton(),
          ]),
        ),
      ),
    );
  }
}
