import 'package:animate_do/animate_do.dart';
import 'package:event_app/fireBase/fireBase_auth_servces.dart';
import 'package:event_app/ui/Screens/home/home_Screen.dart';
import 'package:event_app/ui/Screens/setup/setup_Screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/Theme/app_Color.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});
  static const String routeName = "StartScreen";

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        var user = FirebaseAuth.instance.currentUser;

        var initialRoute = user != null
            ? HomeScreen.routeName
            : SetupScreen.routeName;

        Navigator.pushReplacementNamed(context, initialRoute);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Image.asset(
              'assets/image/Logo_app.png',
              width: size.width * 0.6,
            ),
          ).zoomIn().slideUp(),
          Positioned(
            bottom: 32,
            child: Image.asset(
              'assets/image/Logo2_app.png',
              width: size.width * 0.4,
            ),
          ),
        ],
      ),
    );
  }
}
