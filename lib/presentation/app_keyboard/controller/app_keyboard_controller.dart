import 'package:get/get.dart';

class AppKeyboardController extends GetxController {
  final pressedKeys = <String, RxBool>{}.obs;

  void setPressed(String key, bool isPressed) {
    pressedKeys.putIfAbsent(key, () => false.obs);
    pressedKeys[key]!.value = isPressed;
  }

  bool isPressed(String key) {
    return pressedKeys[key]?.value ?? false;
  }
}
