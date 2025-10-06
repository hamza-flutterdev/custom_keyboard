import '/core/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/core/services/services.dart';
import 'buttons.dart';

class AppKeyboard extends StatelessWidget {
  AppKeyboard({super.key});

  final KeyboardService _service = Get.find<KeyboardService>();
  final List<int> _keysPerRow = [10, 9, 7];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 8, bottom: 24, left: 8, right: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
            List<Widget> rows = [];
            int currentIndex = 0;
            for (int row = 0; row < _keysPerRow.length; row++) {
              int count = _keysPerRow[row];
              List<Widget> rowKeys = [];
              if (row == _keysPerRow.length - 1) {
                rowKeys.add(
                  Obx(
                    () => IconActionButton(
                      onTap: () => _service.isCaps.toggle(),
                      icon: _service.isCaps.value
                          ? Icons.lock
                          : Icons.lock_open,
                    ),
                  ),
                );
              }
              for (
                int i = 0;
                i < count && currentIndex < _service.currentKeys.length;
                i++
              ) {
                final key = _service.currentKeys[currentIndex++];
                rowKeys.add(
                  Obx(
                    () => _KeyCap(
                      label: _service.isCaps.value ? key.toUpperCase() : key,
                      onTap: () => _service.insertText(
                        _service.isCaps.value ? key.toUpperCase() : key,
                      ),
                    ),
                  ),
                );
              }
              if (row == _keysPerRow.length - 1) {
                rowKeys.add(
                  GestureDetector(
                    onTapDown: (_) => _service.startBackspaceHold(),
                    onTapUp: (_) => _service.stopBackspaceHold(),
                    onTapCancel: () => _service.stopBackspaceHold(),
                    child: IconActionButton(
                      onTap: _service.backspace,
                      icon: Icons.backspace,
                    ),
                  ),
                );
              }

              rows.add(
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: rowKeys,
                  ),
                ),
              );
            }

            return Directionality(
              textDirection: _service.textDirection,
              child: Column(children: rows),
            );
          }),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconActionButton(
                onTap: _service.switchLanguage,
                icon: Icons.language,
              ),
              Expanded(
                child: _KeyCap(
                  label: 'Space',
                  flex: 6,
                  onTap: () => _service.insertText(' '),
                ),
              ),

              TextButton(
                onPressed: _service.closeKeyboard,
                child: Text(
                  'Done',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KeyCap extends StatelessWidget {
  final String label;
  final int flex;
  final VoidCallback onTap;
  const _KeyCap({required this.label, required this.onTap, this.flex = 1});

  @override
  Widget build(BuildContext context) {
    final width = (flex == 6)
        ? context.screenWidth * 0.16
        : context.screenWidth * 0.084;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 48,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.black12),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
