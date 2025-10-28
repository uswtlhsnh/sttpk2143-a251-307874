//Import homescreen widget from another file. This screen will be shown afer the splash screen
import 'package:splashscreenlaundry/homescreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SplashScreen());
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //Timer that will execute a function after 3-second
    Future.delayed(Duration(seconds: 3), () {
      //After 3 seconds, it will go to the homescreen page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          //Ensure the widget list to be display is centered within the column
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //loads image from projects 'asset' folder
            Image.asset('assets/78.png', width: 150, height: 150),
            Text(
              'Laundry Planner 🫧',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 54, 136, 244),
              ),
            ),
            //This is loading indicator that will show a simple spinning circle
            //to show the user that the application is loading
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
