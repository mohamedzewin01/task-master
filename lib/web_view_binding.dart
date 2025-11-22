import 'package:easacc_task/web_view_controller.dart';
import 'package:get/get.dart';

class WebViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WebViewScreenController>(() => WebViewScreenController());
  }
}
