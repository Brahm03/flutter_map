import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map_project/location_permission_screen.dart';
import 'package:flutter_map_project/service/location_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    LocationService().checkPermission(
      onRequestCanceled: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LocationPermissionScreen()),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
