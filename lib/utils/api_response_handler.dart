import 'package:computing_project/model/api_response.dart';
import 'package:get/get.dart';

import '../navigation/app_routes.dart';
import 'snackbar_handler.dart';

class ApiResponseHandler {
  static bool handleProtectedApiResponse(ApiResponse response,
      {String errorTitle = "Error"}) {
    if (response.statusCode == 401) {
      Get.offAllNamed(AppRoutes.registration);
      SnackbarHandler.showErrorSnackbar(
          title: "Unauthenticated",
          messages: ["Your login session has expired, please login again"]);
      return false;
    }

    if (!response.success) {
      SnackbarHandler.showErrorSnackbar(
          title: errorTitle, messages: response.message);
      return false;
    }

    return true;
  }

  static bool handleUnprotectedApiResponse(ApiResponse response,
      {String errorTitle = "Error"}) {
    if (!response.success) {
      SnackbarHandler.showErrorSnackbar(
          title: errorTitle, messages: response.message);
      return false;
    }

    return true;
  }
}
