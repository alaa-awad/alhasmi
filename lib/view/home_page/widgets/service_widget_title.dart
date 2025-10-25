import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:proj/core/constant_app.dart';
import '../../../core/colors.dart';
import 'contact_us.dart';


class ServiceWidgetService extends StatelessWidget {
  const ServiceWidgetService({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstantApp.isWebMobile ?
    openInMobile(context):
    openInComputer(context);
  }

  Widget openInComputer(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            serviceCard(
              context: context,
              image: 'assets/images/dubai.jpg',
              title: 'Dubai Service'.tr,
              supTitle: 'Dubai Service sub'.tr,),
            serviceCard(
              context: context,
              image: 'assets/images/dubai air.jpg',
              title: 'Dubai air Service'.tr,
              supTitle: 'Dubai air sub Service'.tr,),
            serviceCard(
              context: context,
              image: 'assets/images/service.jpg',
              title: 'all Service'.tr,
              supTitle: 'all Service sub'.tr,),
          ],
        ),
        const SizedBox(height: 25,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            serviceCard(
              context: context,
              image: 'assets/images/delivery order.jpg',
              title: 'Delivery Order'.tr,
              supTitle: 'Delivery Order sub'.tr,),
            serviceCard(
              context: context,
              image: 'assets/images/food delivery.jpeg',
              title: 'food order'.tr,
              supTitle: 'food order sub'.tr,),
            serviceCard(
              context: context,
              image: 'assets/images/factory order.jpg',
              title: 'factory order'.tr,
              supTitle: 'factory order sub'.tr,),
          ],
        ),
        const SizedBox(height: 25,),
      ],
    );
  }

 Widget openInMobile(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            serviceCard(
              context: context,
              image: 'assets/images/dubai.jpg',
              title: 'Dubai Service'.tr,
              supTitle: 'Dubai Service sub'.tr,),
            serviceCard(
              context: context,
              image: 'assets/images/dubai air.jpg',
              title: 'Dubai air Service'.tr,
              supTitle: 'Dubai air sub Service'.tr,),
          ],
        ),
        const SizedBox(height: 25,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            serviceCard(
              context: context,
              image: 'assets/images/service.jpg',
              title: 'all Service'.tr,
              supTitle: 'all Service sub'.tr,),
            serviceCard(
              context: context,
              image: 'assets/images/delivery order.jpg',
              title: 'Delivery Order'.tr,
              supTitle: 'Delivery Order sub'.tr,),
          ],
        ),
        const SizedBox(height: 25,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            serviceCard(
              context: context,
              image: 'assets/images/food delivery.jpeg',
              title: 'food order'.tr,
              supTitle: 'food order sub'.tr,),
            serviceCard(
              context: context,
              image: 'assets/images/factory order.jpg',
              title: 'factory order'.tr,
              supTitle: 'factory order sub'.tr,),
          ],
        ),
        const SizedBox(height: 25,),
      ],
    );
 }
}

Widget serviceCard(
    {required BuildContext context,
    required String image,
    required String title,
    required String supTitle}) {
  return Card(
    child: Container(
      width:ConstantApp.isWebMobile? ConstantApp.getWidth(context) * 0.42 : ConstantApp.getWidth(context) * 0.25,
      height: ConstantApp.getHeight(context)*0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15)),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: ConstantApp.textStyle(context: context , fontWeight: FontWeight.bold,color: primaryColor),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Text(
              supTitle,
              style: ConstantApp.textStyle(context: context),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0 , horizontal: 20),
            child: MaterialButton(
              onPressed: whatsCall,
              textColor: Colors.white,
              color: primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child:   Padding(
                padding:  EdgeInsets.symmetric(vertical: ConstantApp.isWebMobile? 4:  8.0 , horizontal: ConstantApp.isWebMobile? 0: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(FontAwesomeIcons.whatsapp,color: Colors.white,size: 25,),
                    const SizedBox(width: 5,),
                    Text("WhatsApp".tr),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
