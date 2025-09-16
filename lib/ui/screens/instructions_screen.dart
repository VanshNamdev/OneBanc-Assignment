import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:salaryup/ui/screens/permissions_screen.dart';
import 'package:salaryup/ui/util/bullet_list.dart';

class InstructionsScreen extends StatefulWidget {
  const InstructionsScreen({super.key});

  @override
  State<InstructionsScreen> createState() => _InstructionsScreenState();
}

class _InstructionsScreenState extends State<InstructionsScreen> {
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0),
              child: Column(
                // mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 110),
                  const Center(
                    child: Text(
                      "Are you ready?",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "You should have:",
                    style: TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  BulletText(text: "Original PAN card"),
                  BulletText(text: "Aadhaar number"),
                  BulletText(
                    text: "Access to Aadhaar linked mobile number to get OTP",
                  ),
                  BulletText(text: "White blank sheet & black pen"),
                  const SizedBox(height: 24),
                  const Text(
                    "Do make sure you’re in a well-lit room with a plain wall in the background",
                    style: TextStyle(fontSize: 17, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 50,
            right: 50,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PermissionScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 94, 46, 176),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Yes, I'm ready",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
