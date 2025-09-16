import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:implicitly_animated_reorderable_list_2/implicitly_animated_reorderable_list_2.dart';
import 'package:implicitly_animated_reorderable_list_2/transitions.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:salaryup/ui/screens/fallbackScreens/camera_fallback_screen.dart';
import 'package:salaryup/ui/screens/fallbackScreens/location_fallback_screen.dart';
import 'package:salaryup/ui/screens/fallbackScreens/microphone_fallback_screen.dart';
import 'package:salaryup/ui/screens/fallbackScreens/phoneIdentity_fallback_screen.dart';
import 'package:salaryup/ui/screens/fallbackScreens/sms_fallback_screen.dart';
import 'package:salaryup/ui/util/dotted_line.dart';

class PermissionItem {
  final String title;
  final String subtitle;
  final SvgPicture image;
  final Permission permission;
  PermissionStatus status;

  PermissionItem({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.permission,
    this.status = PermissionStatus.denied,
  });
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PermissionItem &&
          runtimeType == other.runtimeType &&
          title == other.title;

  @override
  int get hashCode => title.hashCode;
}

class PermissionScreen extends StatefulWidget {
  const PermissionScreen({super.key});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> {
  final List<PermissionItem> _permissions = [
    PermissionItem(
      title: "Phone Identity",
      subtitle: "We need this access to verify your mobile number",
      image: SvgPicture.asset('assets/images/phone.svg'),
      permission: Permission.phone,
    ),
    PermissionItem(
      title: "SMS Read",
      subtitle: "We need this access to read OTP messages",
      image: SvgPicture.asset('assets/images/sms.svg'),
      permission: Permission.sms,
    ),
    PermissionItem(
      title: "Camera",
      subtitle: "We need this access to capture your documents",
      image: SvgPicture.asset('assets/images/camera.svg'),
      permission: Permission.camera,
    ),
    PermissionItem(
      title: "Microphone",
      subtitle: "We need this access for seamless KYC process",
      image: SvgPicture.asset('assets/images/mic.svg'),
      permission: Permission.microphone,
    ),
    PermissionItem(
      title: "Location",
      subtitle:
          "We need this to verify communication address during Video KYC process",
      image: SvgPicture.asset('assets/images/location.svg'),
      permission: Permission.location,
    ),
  ];

  int _currentIndex = 0;
  bool _isAnimating = false;

  Future<void> _requestNextPermission() async {
    debugPrint("Requesting permission for index $_currentIndex");
    if (_currentIndex >= _permissions.length) return;

    setState(() => _isAnimating = true);

    final item = _permissions[_currentIndex];
    final status = await item.permission.request();

    setState(() {
      item.status = status;
      _isAnimating = false;
    });
    debugPrint("Permission ${item.title} status: $status");

    // Wait for animation, then move to next
    await Future.delayed(const Duration(milliseconds: 600));
    if (status.isGranted && _currentIndex < _permissions.length - 1) {
      setState(() {
        final grantedItem = _permissions.removeAt(_currentIndex);
        _permissions.add(grantedItem);
        if (_permissions.any((p) => !p.status.isGranted)) {
          _currentIndex = 0;
        }
      });
    } else if (status.isDenied || status.isPermanentlyDenied) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            switch (item.permission) {
              case Permission.phone:
                return PhoneidentityFallbackScreen(
                  onEnable: () async {
                    final status = await item.permission.request();
                    if (status.isGranted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                );
              case Permission.sms:
                return SmsFallbackScreen(
                  onEnable: () async {
                    final status = await item.permission.request();
                    if (status.isGranted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                );
              case Permission.camera:
                return CameraFallbackScreen(
                  onEnable: () async {
                    final status = await item.permission.request();
                    if (status.isGranted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                );
              case Permission.microphone:
                return MicrophoneFallbackScreen(
                  onEnable: () async {
                    final status = await item.permission.request();
                    if (status.isGranted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                );
              case Permission.location:
                return LocationFallbackScreen(
                  onEnable: () async {
                    final status = await item.permission.request();
                    if (status.isGranted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                );
              default:
                return const Scaffold(
                  body: Center(child: Text("Permission not handled")),
                );
            }
          },
        ),
      ).then((granted) {
        if (granted == true) {
          setState(() {
            item.status = PermissionStatus.granted;
            final grantedItem = _permissions.removeAt(_currentIndex);
            _permissions.add(grantedItem);
            if (_permissions.any((p) => !p.status.isGranted)) {
              _currentIndex = 0;
            }
          });
        }
      });
    }
  }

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
            bottom: 100,
            child: SvgPicture.asset(
              'assets/images/permissions-graphic.svg',
              height: 285,
              width: 250,
            ),
          ),
          Positioned(
            top: 50,
            right: 20,

            child: SvgPicture.asset('assets/images/OneBanc-Logo.svg'),
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 120),
                  const Text(
                    "We need Few permissions for seamless account opening journey",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 40),

                  SizedBox(
                    height: 500,
                    child: ImplicitlyAnimatedList<PermissionItem>(
                      items: _permissions,
                      areItemsTheSame: (a, b) => a.title == b.title,
                      itemBuilder: (context, animation, item, idx) {
                        final isCurrent = idx == _currentIndex;
                        final isGranted = item.status.isGranted;
                        return SizeFadeTransition(
                          animation: animation,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 100),
                            padding: const EdgeInsets.fromLTRB(16,0,16,0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    if (isGranted)
                                      SizedBox(width: isCurrent ? 0 : 7.7),
                                    if (!isGranted && !isCurrent)
                                      SizedBox(width: 7.7),
                                    CircleAvatar(
                                      radius: isCurrent ? 25 : 17,
                                      child:
                                          isGranted
                                              ? SvgPicture.asset(
                                                'assets/images/tick.svg',
                                                height: isCurrent ? 50 : 50,
                                                width: isCurrent ? 50 : 50,
                                              )
                                              : item.image,
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.title,
                                            style: TextStyle(
                                              fontWeight:
                                                  isCurrent
                                                      ? FontWeight.w600
                                                      : FontWeight.w400,
                                              fontSize: isCurrent ? 20 : 17,
                                              color: Colors.black,
                                            ),
                                          ),
                                          if (isCurrent)
                                            Text(
                                              item.subtitle,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[700],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                if (idx < _permissions.length - 1)
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(23, 0, 0, 0),
                                    child: DottedLine(
                                      height: 27,
                                      color: Colors.grey.shade400,
                                      dotSize: 2.5,
                                      spacing: 3,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_currentIndex < _permissions.length)
            Positioned(
              bottom: 45,
              left: 50,
              right: 50,

              child: ElevatedButton(
                onPressed: () {
                  _requestNextPermission();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 94, 46, 176),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Grant Permission",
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
