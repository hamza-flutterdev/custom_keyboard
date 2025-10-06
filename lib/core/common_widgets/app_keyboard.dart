import '/core/common_widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/core/services/keyboard_service.dart';

class AppKeyboard extends StatelessWidget {
  AppKeyboard({super.key});

  final KeyboardService _service = Get.find<KeyboardService>();
  final RxBool _isCaps = false.obs;
  final List<String> keys = const [
    'q',
    'w',
    'e',
    'r',
    't',
    'y',
    'u',
    'i',
    'o',
    'p',
    'a',
    's',
    'd',
    'f',
    'g',
    'h',
    'j',
    'k',
    'l',
    'z',
    'x',
    'c',
    'v',
    'b',
    'n',
    'm',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 8, bottom: 24, left: 8, right: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final k in keys)
                Obx(
                  () => _KeyCap(
                    label: _isCaps.value ? k.toUpperCase() : k,
                    onTap: () => _service.insertText(
                      _isCaps.value ? k.toUpperCase() : k,
                    ),
                  ),
                ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              Obx(
                () => IconActionButton(
                  onTap: () {
                    _isCaps.toggle();
                  },
                  icon: _isCaps.value ? Icons.lock : Icons.lock_open,
                ),
              ),
              Expanded(
                child: _KeyCap(
                  label: 'Space',
                  flex: 6,
                  onTap: () => _service.insertText(' '),
                ),
              ),
              GestureDetector(
                onTapDown: (_) => _service.startBackspaceHold(),
                onTapUp: (_) => _service.stopBackspaceHold(),
                onTapCancel: () => _service.stopBackspaceHold(),
                child: IconActionButton(
                  onTap: _service.backspace,
                  icon: Icons.backspace,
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
    final width = (flex == 6) ? 240.0 : 36.0;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 48,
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
