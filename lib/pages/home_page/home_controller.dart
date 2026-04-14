import 'package:computing_project/api/user_api.dart';
import 'package:computing_project/model/category.dart';
import 'package:computing_project/utils/api_response_handler.dart';
import 'package:computing_project/utils/notifications_handler.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class HomeController extends GetxController {
  final ColorScheme colorScheme = Get.theme.colorScheme;
  RxList<Category> tasks = <Category>[].obs;
  RxList<String> categories = <String>[].obs;
  final profileKey = GlobalKey();
  final clockKey = GlobalKey();
  final bookKey = GlobalKey();
  final desktopKey = GlobalKey();
  RxString username = "".obs;
  List<TargetFocus> tutorialTargets = [];

  @override
  void onInit() {
    super.onInit();
    prepareTutorial();
    requestNotificaions();
    verifyUsername();
  }

  void requestNotificaions() async {
    await NotificationsHandler.instance.requestNotificationPermission();
  }

  void verifyUsername() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString("username") ?? "";
    if (username.value.isNotEmpty) {
      return;
    }

    final userData = await UserApi.getUserProfile();
    if (!ApiResponseHandler.handleProtectedApiResponse(userData)) {
      return;
    }
    username.value = userData.data['cw_username'];
    prefs.setString("username", username.value);
  }

  void startTutorial(BuildContext context) {
    prepareTutorial();
    TutorialCoachMark(
        targets: tutorialTargets,
        textSkip: "Skip Tutorial?",
        textStyleSkip: TextStyle(
            fontSize: 16,
            color: colorScheme.onPrimary,
            fontWeight: FontWeight.bold),
        alignSkip: Alignment.bottomCenter,
        paddingFocus: 5,
        opacityShadow: 0.9,
        onFinish: () {
          return true;
        }).show(context: context);
  }

  void prepareTutorial() {
    List<TargetFocus> targets = [
      TargetFocus(
          identify: "Settings",
          keyTarget: profileKey,
          enableOverlayTab: true,
          enableTargetTab: true,
          contents: [
            TargetContent(
                align: ContentAlign.bottom,
                child: Text(
                  "Here we have your app settings. \nAccess it to log out, customize your homepage, and manage your preferences.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: colorScheme.onPrimary),
                ))
          ]),
      TargetFocus(
          identify: "Task List",
          keyTarget: bookKey,
          enableOverlayTab: true,
          enableTargetTab: true,
          contents: [
            TargetContent(
                align: ContentAlign.bottom,
                child: Text(
                  "Here we have your task list. \nYou can view, organize, and manage all your to-do items here.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: colorScheme.onPrimary),
                ))
          ]),
      TargetFocus(
          identify: "Study Timer",
          keyTarget: clockKey,
          enableOverlayTab: true,
          enableTargetTab: true,
          contents: [
            TargetContent(
                align: ContentAlign.right,
                child: Text(
                  "Here we have your study timer. \nSet your timer, choose your study mode, and stay on track.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: colorScheme.onPrimary),
                ))
          ]),
      TargetFocus(
          identify: "Desktop",
          keyTarget: desktopKey,
          enableOverlayTab: true,
          enableTargetTab: true,
          contents: [
            TargetContent(
                customPosition: CustomTargetContentPosition(
                    top: 100, left: 100, right: 100),
                align: ContentAlign.custom,
                child: Text(
                  "And last but not least, your desktop for you to fiddle around with.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: colorScheme.onPrimary),
                ))
          ]),
    ];

    tutorialTargets = targets;
  }
}
