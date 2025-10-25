
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:proj/core/colors.dart';
import 'package:url_launcher/url_launcher.dart';
import 'contact_item.dart';



///ToDO : Add here your location
String emailAccount = "alhashmicompany905@gmail.com";

class ConnectUs extends StatelessWidget {
  const ConnectUs({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      color: primaryColor,
      width: MediaQuery.of(context).size.width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
                onTap: telephone,
                child: contactItem(
                  icon: FontAwesomeIcons.phone,
                  text: "0505634496",
                )),
            InkWell(
              onTap: whatsCall,
              child: contactItem(
                  icon: FontAwesomeIcons.whatsapp, text: "0505634496"),
            ),
            InkWell(
              onTap: whatsCall,
              child: contactItem(
                  icon: FontAwesomeIcons.locationDot, text: "United Arab Emirates"),
            ),
            // InkWell(
            //     onTap: email,
            //     child:
            //     contactItem(icon: Icons.email, text: emailAccount)),

          ],),
      ),
    );
  }
}

///ToDO : Add here your Number
void whatsCall() {
  launchUrl(Uri.parse('https://wa.me/${00971}0505634496?text=Hi'),
      mode: LaunchMode.externalApplication);
}

///ToDO : Add here your location
void location() async {
  await MapLauncher.showMarker(
    mapType: MapType.google,
    coords: Coords(24.466667, 54.36666),
    title: "Abo Dubai",
    description: "Location Abo Dubai",
  );
}


void email() {
  launch("mailto:$emailAccount?subject");
}

///ToDO : Add here your number
void telephone() async{
  await launch("tel://0505634496");
}

