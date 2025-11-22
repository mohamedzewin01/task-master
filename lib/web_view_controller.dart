import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:easacc_task/setting_controller.dart';
import 'package:easacc_task/storage_services.dart';

class WebViewScreenController extends GetxController {
  late WebViewController webController;

  RxInt loadingProgress = 0.obs; // نسبة التحميل
  RxString url = "".obs;          // URL الحالي

  @override
  void onInit() async {
    super.onInit();

    final settings = Get.find<SettingsController>();

    // احصل على الرابط المخزن
    String storedUrl = await StorageService.getUrl();
    url.value = storedUrl;

    if (storedUrl.isNotEmpty) {
      webController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (progress) {
              loadingProgress.value = progress; // تحديث النسبة
            },
          ),
        )
        ..loadRequest(Uri.parse(storedUrl));

      // راقب أي تغييرات لاحقة
      ever(settings.savedUrl, (newUrl) {
        url.value = newUrl;
        webController.loadRequest(Uri.parse(newUrl));
      });
    }
  }
}
