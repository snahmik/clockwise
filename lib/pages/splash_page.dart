import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../api/authentication_api.dart';
import '../navigation/app_routes.dart';
import '../utils/notifications_handler.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Future<void> authenticateUser() async {
    final userAuthResponse = await AuthenticationApi.authenticateUser();
    if (!userAuthResponse.success) {
      Get.offAllNamed(AppRoutes.registration);
      return;
    }

    Get.offAllNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await NotificationsHandler.instance.requestNotificationPermission();
      await NotificationsHandler.instance.showNotification(1, "Hello", "This is a test notification");
      await NotificationsHandler.instance.showNotification(2, "Hello", "This is a test notificationnn hohoho");
      await Future.delayed(const Duration(seconds: 2));
      await authenticateUser();
    });

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: const Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Clockwise", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                      Text("time management done right", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ),
                Text("Version Alpha 1.0.0"),
              ],
            ),
          );
        },
      ),
    );
  }
}
