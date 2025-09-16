import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PhoneidentityFallbackScreen extends StatelessWidget {
  final Future<void> Function()? onEnable;
  const PhoneidentityFallbackScreen({super.key, this.onEnable});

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
                const SizedBox(height: 120),
                SvgPicture.asset('assets/images/phone-graphic.svg'),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: RichText(
                    textAlign: TextAlign.center,
                    softWrap: true,
                    text: const TextSpan(
                      text: "We won't be able to proceed with your ",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: 'mobile verification',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(text: ' without '),
                        TextSpan(
                          text: 'phone permission',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () async{
                    if (onEnable != null) {
                      await onEnable!();
                    }
                  },
                  child: Text(
                    "Enable",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
