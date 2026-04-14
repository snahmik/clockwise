import 'package:computing_project/utils/api_response_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../api/authentication_api.dart';
import '../../api/user_api.dart';
import '../../navigation/app_routes.dart';
import '../../utils/snackbar_handler.dart';

class SettingsController extends GetxController {
  Rx<TextEditingController> usernameController = TextEditingController().obs;

  final isAnalogClock = true.obs;
  final isDarkTheme = false.obs;
  final useAltHomeTheme = false.obs;

  final email = ''.obs;
  final birthdate = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getUserProfile();
  }

  @override
  void onClose() {
    usernameController.value.dispose();
    super.onClose();
  }

  Future<void> editUsername() async {
    if (usernameController.value.text.trim().isEmpty) {
      SnackbarHandler.showErrorSnackbar(
        title: "Invalid Input",
        messages: ["Username cannot be empty."],
      );
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await UserApi.editUserProfile(
      fieldsToUpdate: {
        'cw_username': usernameController.value.text.trim(),
      },
    );

    if (!ApiResponseHandler.handleProtectedApiResponse(response)) {
      return;
    }

    prefs.setString("username", usernameController.value.text.trim());
  }

  Future<void> getUserProfile() async {
    try {
      final userAuthResponse = await AuthenticationApi.authenticateUser();

      if (!userAuthResponse.success) {
        SnackbarHandler.showErrorSnackbar(
          title: "Error",
          messages: ["Authentication failed."],
        );
        return;
      }

      final userId = userAuthResponse.data['userId'];

      final response = await Supabase.instance.client
          .from('cw_user_profile')
          .select()
          .eq('cw_user_id', userId)
          .maybeSingle();

      if (response == null) {
        SnackbarHandler.showErrorSnackbar(
          title: "Error",
          messages: ["User profile not found."],
        );
        return;
      }

      usernameController.value.text = response['username']?.toString() ?? '';
      email.value = response['email']?.toString() ?? '';
      birthdate.value = response['birthdate']?.toString() ?? '';
      useAltHomeTheme.value = response['use_alt_home_theme'] ?? false;
      isDarkTheme.value = response['dark_theme'] ?? false;
      isAnalogClock.value = response['analog_clock'] ?? true;
    } catch (e) {
      SnackbarHandler.showErrorSnackbar(
        title: "Error",
        messages: ["Failed to load user data."],
      );
    }
  }

  Future<void> saveUserProfile() async {
    if (usernameController.value.text.trim().isEmpty) {
      SnackbarHandler.showErrorSnackbar(
        title: "Invalid Input",
        messages: ["Username cannot be empty."],
      );
      return;
    }

    final updateResponse = await UserApi.editUserProfile(
      fieldsToUpdate: {
        'username': usernameController.value.text.trim(),
        'analog_clock': isAnalogClock.value,
        'dark_theme': isDarkTheme.value,
        'use_alt_home_theme': useAltHomeTheme.value,
      },
    );

    if (!updateResponse.success) {
      SnackbarHandler.showErrorSnackbar(
        title: "Update Failed",
        messages: _normalizeError(updateResponse.message),
      );
      return;
    }

    Get.snackbar(
      "Success",
      "Profile updated successfully!",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void toggleClockType() => isAnalogClock.toggle();
  void toggleTheme(bool value) => isDarkTheme.value = value;
  void toggleHomeTheme(bool value) => useAltHomeTheme.value = value;

  void onLogout() async {
    final response = await AuthenticationApi.signOutUser();
    if (!response.success) {
      SnackbarHandler.showErrorSnackbar(
        title: "Logout Failed",
        messages: _normalizeError(response.message),
      );
      return;
    }

    Get.offAllNamed(AppRoutes.registration);
  }

  void onDeleteAccount() async {
    final response = await AuthenticationApi.deleteUserAccount();
    if (!response.success) {
      SnackbarHandler.showErrorSnackbar(
        title: "Account Deletion Failed",
        messages: _normalizeError(response.message),
      );
      return;
    }

    Get.offAllNamed(AppRoutes.registration);
  }

  List<String> _normalizeError(dynamic message) {
    if (message is String) return [message];
    if (message is List<String>) return message;
    return [message.toString()];
  }
}