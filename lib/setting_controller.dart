import 'package:easacc_task/storage_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  TextEditingController urlController = TextEditingController();
  RxString savedUrl = "".obs; // علشان WebViewScreen يسمع التغيير

  @override
  void onInit() async {
    super.onInit();
    String url = await StorageService.getUrl();
    urlController.text = url;
    savedUrl.value = url; // أول قيمة
  }

  saveUrl() async {
    String url = urlController.text.trim();

    if (!url.startsWith("http")) {
      url = "https://$url";
    }

    // 1️⃣ تخزين في SharedPreferences
    await StorageService.saveUrl(url);

    // 2️⃣ تحديث القيمة علشان WebViewScreenController يسمعها
    savedUrl.value = url;

    Get.snackbar("Saved", "URL saved successfully");
  }
}
