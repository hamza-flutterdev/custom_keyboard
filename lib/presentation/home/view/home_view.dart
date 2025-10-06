import '/core/global_keys/global_keys.dart';
import '/core/common_widgets/common_widgets.dart';
import '/presentation/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/core/services/services.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final service = Get.find<KeyboardService>();

    return GestureDetector(
      behavior: HitTestBehavior.deferToChild,
      onTapDown: (details) {
        service.handleTapDown(context, details.globalPosition);
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Custom Keyboard'), centerTitle: true),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  spacing: 12,
                  children: [
                    TextField(
                      controller: controller.firstNameController,
                      focusNode: controller.firstFocus,
                      readOnly: true,
                      showCursor: true,
                      decoration: const InputDecoration(
                        labelText: 'First name',
                        border: OutlineInputBorder(),
                      ),
                      onTap: () => service.openKeyboardFor(
                        controller.firstNameController,
                        controller.firstFocus,
                      ),
                    ),
                    TextField(
                      controller: controller.lastNameController,
                      focusNode: controller.lastFocus,
                      readOnly: true,
                      showCursor: true,
                      decoration: const InputDecoration(
                        labelText: 'Last name',
                        border: OutlineInputBorder(),
                      ),
                      onTap: () => service.openKeyboardFor(
                        controller.lastNameController,
                        controller.lastFocus,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Obx(
                () => service.showKeyboard.value
                    ? AppKeyboard(key: globalKey)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
