import 'dart:async';
import 'package:custom_keyboard/core/global_keys/global_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KeyboardService extends GetxService {
  final showKeyboard = false.obs;
  TextEditingController? _activeController;
  FocusNode? activeFocus;
  Timer? _backspaceTimer;

  void openKeyboardFor(TextEditingController controller, FocusNode focus) {
    _activeController = controller;
    activeFocus = focus;
    showKeyboard.value = true;
    focus.requestFocus();
  }

  void closeKeyboard() {
    showKeyboard.value = false;
    _activeController = null;
    activeFocus = null;
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void handleTapDown(BuildContext context, Offset tapPosition) {
    if (!showKeyboard.value) return;
    final renderBox =
        globalKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) {
      closeKeyboard();
      return;
    }
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;
    final rect = Rect.fromLTWH(offset.dx, offset.dy, size.width, size.height);
    if (!rect.contains(tapPosition)) {
      closeKeyboard();
    }
  }

  void insertText(String text) {
    final activeController = _activeController;
    if (activeController == null) return;
    final sel = activeController.selection;
    final full = activeController.text;
    final start = (sel.start >= 0) ? sel.start : full.length;
    final end = (sel.end >= 0) ? sel.end : full.length;
    final newText = full.replaceRange(start, end, text);
    final newOffset = start + text.length;
    activeController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newOffset),
    );
  }

  void backspace() {
    final activeController = _activeController;
    if (activeController == null) return;
    final sel = activeController.selection;
    final full = activeController.text;
    final start = (sel.start >= 0) ? sel.start : full.length;
    final end = (sel.end >= 0) ? sel.end : full.length;
    if (start != end) {
      final newText = full.replaceRange(start, end, '');
      activeController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: start),
      );
      return;
    }
    if (start == 0) return;
    final delStart = start - 1;
    final newText = full.replaceRange(delStart, start, '');
    activeController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: delStart),
    );
  }

  void moveCursorLeft() {
    final activeController = _activeController;
    if (activeController == null) return;
    final start = (activeController.selection.start >= 0)
        ? activeController.selection.start
        : activeController.text.length;
    final pos = (start <= 0) ? 0 : start - 1;
    activeController.selection = TextSelection.collapsed(offset: pos);
  }

  void moveCursorRight() {
    final activeController = _activeController;
    if (activeController == null) return;
    final start = (activeController.selection.start >= 0)
        ? activeController.selection.start
        : activeController.text.length;
    final pos = (start >= activeController.text.length)
        ? activeController.text.length
        : start + 1;
    activeController.selection = TextSelection.collapsed(offset: pos);
  }

  void startBackspaceHold() {
    backspace();
    _backspaceTimer?.cancel();
    _backspaceTimer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      backspace();
    });
  }

  void stopBackspaceHold() {
    _backspaceTimer?.cancel();
    _backspaceTimer = null;
  }

  @override
  void onClose() {
    _backspaceTimer?.cancel();
    super.onClose();
  }
}
