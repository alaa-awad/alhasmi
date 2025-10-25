import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:proj/view/home_page/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/constant_app.dart';
import 'core/lanaguage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ConstantApp.sharedPreferences = await SharedPreferences.getInstance();
  ConstantApp.lang = ConstantApp.sharedPreferences!.getString("lang") ?? "ar";
  ConstantApp.countryCode =
      ConstantApp.sharedPreferences!.getString("country") ?? "Ar";
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final Future<FirebaseApp> _inti = Firebase.initializeApp();
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      translations: Language(),
      ///ToDO : change here to your title
      title: 'شركة الهاشمي لتوصيل ال VIP',
      debugShowCheckedModeBanner: false,
      locale: Locale(
          ConstantApp.lang.toString(), ConstantApp.countryCode.toString()),
      //fallbackLocale: const Locale("en", "US"),
      fallbackLocale: const Locale("ar", "Ar"),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: FutureBuilder(
        future: _inti,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            debugPrint("Error");
          }
          if (snapshot.connectionState == ConnectionState.done) {
            return const HomePage();
          }
          return const CircularProgressIndicator();
        },
      ),
    );
  }
}



///ToDo : notes

// Language File
// Supports Arabic and English languages
// All titles, services and texts are in the language file.
// lib -> core - language.dart
// every item in this file is like { key : value }
// Leave the key as is and only change the value.
// You can add any language you want, but keep the keys as they are.

// Contact us File
// lib -> view -> home_page -> widgets -> contact_us.dart
// It contains functions for communication, WhatsApp, email and website.
// Follow the to do instructions and explain what each function should change.


// Images
// As you know all the images are in the assets file.
// You can put the images you want and edit them with the program


// Hosting
// For me, I use Firebase hosting, it's easy and free.
// You can use any hosting you want.
// Of course, the site is not tied to any hosting, you have to link it to your own hosting.


// Platforms
// The project works as a mobile application, a Windows application and a web page.
