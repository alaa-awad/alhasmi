import 'package:flutter/material.dart';
import 'package:proj/view/home_page/widgets/contact_us.dart';
import 'package:proj/view/home_page/widgets/custom_app_Image.dart';
import 'package:proj/view/home_page/widgets/custom_app_bar.dart';
import 'package:proj/view/home_page/widgets/service_widget_title.dart';
import '../../core/constant_app.dart';

final ScrollController scrollController = ScrollController();
var containerKey = UniqueKey();

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const CustomAppBar(),
              SizedBox(
                  width: ConstantApp.getWidth(context),
                  height: ConstantApp.isWebMobile
                      ? ConstantApp.getHeight(context) * 0.35
                      : ConstantApp.getHeight(context) * 0.55,
                  child: const CustomAppImage()),
              const ServiceWidgetService(),
              // const ServiceWidget(),
              ConstantApp.isWebMobile
                  ? const SizedBox(
                      height: 25,
                    )
                  : const SizedBox(),
              const ConnectUs(),
              Container(
                key: containerKey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
