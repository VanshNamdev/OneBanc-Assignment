import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:salaryup/ui/screens/instructions_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            child: Align(
              alignment: Alignment.topRight,
              child: SvgPicture.asset(
                'assets/images/bg-upper-curve.svg',
                height: 150,
              ),
            ),
          ),
          Positioned(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: SvgPicture.asset(
                'assets/images/bg-lower-curve.svg',
                height: 75,
              ),
            ),
          ),
          Positioned(
            top: 50,
            right: 20,

            child: SvgPicture.asset('assets/images/OneBanc-Logo.svg'),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 110),
                SvgPicture.asset('assets/images/welcome-graphic.svg'),
                const SizedBox(height: 24),
                // Title
                const Text(
                  'Welcome to OneBanc!',
                  style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                // Subtitle
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.0),
                  child: Text(
                    "Let's join hands in the journey\ntowards financial wellness",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 94, 46, 176),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InstructionsScreen(),
                      ),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 7.0),
                    child: Text(
                      'Get Started',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 45,
            left: 50,
            right: 50,

            child: Column(
              children: [
                const SizedBox(height: 24),
                const Text(
                  'Banking Partner',
                  style: TextStyle(fontSize: 13, color: Colors.black),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/images/ic_kotak.svg', height: 30),
                    const SizedBox(width: 10),
                    Container(
                      width: 1,
                      height: 25,
                      color: const Color.fromARGB(255, 190, 189, 189),
                    ),
                    const SizedBox(width: 10),
                    SvgPicture.asset(
                      'assets/images/ic_yesbank.svg',
                      height: 30,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
