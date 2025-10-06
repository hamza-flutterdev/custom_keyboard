import 'package:get/get.dart';
import '/core/services/services.dart';
import '/presentation/home/controller/home_controller.dart';

class DependencyInjection {
  static void init() {
    Get.lazyPut(() => KeyboardService(), fenix: true);
    Get.lazyPut(() => HomeController(), fenix: true);
  }
}
