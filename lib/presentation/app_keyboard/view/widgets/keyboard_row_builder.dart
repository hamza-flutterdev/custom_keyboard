import 'package:flutter/material.dart';
import '/core/common_widgets/buttons.dart';
import '/core/helper/keyboard_helper.dart';
import '/core/enums/keyboard_enums.dart';
import '/core/constants/constants.dart';
import '/core/services/services.dart';
import 'key_cap.dart';

class KeyboardRowBuilder {
  final KeyboardService service;
  final BuildContext context;

  KeyboardRowBuilder(this.service, this.context);

  List<Widget> buildRows() {
    List<Widget> rows = [];
    int currentIndex = 0;
    final keysPerRow = KeyboardHelpers.getKeysPerRow(service.currentMode.value);

    for (int row = 0; row < keysPerRow.length; row++) {
      rows.add(_buildRow(row, keysPerRow, currentIndex));
      currentIndex += keysPerRow[row];
    }
    return rows;
  }

  Widget _buildRow(int row, List<int> keysPerRow, int startIndex) {
    final count = keysPerRow[row];
    final isLastRow = row == keysPerRow.length - 1;
    final isLetters = service.currentMode.value == KeyboardMode.letters;
    final isNumbers = service.currentMode.value == KeyboardMode.numbers;

    List<Widget> rowKeys = [];

    if (isLastRow && isLetters) {
      rowKeys.add(
        IconActionButton(
          onTap: () => service.toggleCapsState(),
          icon: KeyboardHelpers.getCapsIcon(service.capsState.value),
        ),
      );
    }

    final keyWidth = KeyboardHelpers.calculateKeyWidth(
      count,
      context.screenWidth,
      isLastRow,
      isNumbers,
    );

    for (
      int i = 0;
      i < count && startIndex + i < service.currentKeys.length;
      i++
    ) {
      final key = service.currentKeys[startIndex + i];
      final displayKey = KeyboardHelpers.formatKeyForDisplay(
        key,
        service.capsState.value,
        isLetters,
      );

      rowKeys.add(
        KeyCap(
          label: displayKey,
          width: keyWidth > 0 ? keyWidth : null,
          onTap: () => service.insertText(displayKey),
        ),
      );
    }

    if (isLastRow) {
      rowKeys.add(
        GestureDetector(
          onTapDown: (_) => service.startBackspaceHold(),
          onTapUp: (_) => service.stopBackspaceHold(),
          onTapCancel: () => service.stopBackspaceHold(),
          child: IconActionButton(
            onTap: service.backspace,
            icon: Icons.backspace,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: rowKeys,
      ),
    );
  }
}
