import 'package:flutter_body_health_calculator_app/views/home_ui.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeUi())
        );
      }
    );

    super.initState();
  }




  
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final shortestSide = screenSize.shortestSide;

    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenSize.width * 0.06,
            vertical: screenSize.height * 0.04,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: shortestSide * 0.5,
                height: shortestSide * 0.5,
                fit: BoxFit.contain,
              ),
              SizedBox(height: shortestSide * 0.05),
              Text(
                'Body Health Calculator',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: shortestSide * 0.065,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: shortestSide * 0.07),
              SizedBox(
                width: shortestSide * 0.1,
                height: shortestSide * 0.1,
                child: CircularProgressIndicator(
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: shortestSide * 0.008,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}