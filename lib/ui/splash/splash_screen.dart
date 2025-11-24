import 'package:flutter/material.dart';
import 'package:news_c16/core/provider/app_config_provider.dart';
import 'package:news_c16/ui/home/home_screen.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = "/splash";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration (seconds: 3)).then((Value){
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });

  }
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Image.asset(
                  "assets/images/${provider.isDark ? "dark_logo.png" : "light_logo.png"}",
                ),
              ),
            ),
            Center(
              child: Image.asset(
                "assets/images/${provider.isDark ? "dark_branding.png" : "light_branding.png"}",
                width: MediaQuery.sizeOf(context).width * 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
