import 'package:flutter_easyloading/flutter_easyloading.dart';

class ToastUtils {
  static void init() {
    EasyLoading.instance
      ..displayDuration = const Duration(milliseconds: 2000)
      ..indicatorType = EasyLoadingIndicatorType.ring
      ..loadingStyle = EasyLoadingStyle.dark
      ..indicatorSize = 45.0
      ..radius = 10.0
      ..userInteractions = false
      ..dismissOnTap = false;
  }

  static void showLoading([String? status]) {
    EasyLoading.show(status: status ?? 'Loading...');
  }

  static void dismiss() {
    EasyLoading.dismiss();
  }

  static void showSuccess(String status) {
    EasyLoading.showSuccess(status);
  }

  static void showError(String status) {
    EasyLoading.showError(status);
  }

  static void showToast(String status) {
    EasyLoading.showToast(status);
  }
}
