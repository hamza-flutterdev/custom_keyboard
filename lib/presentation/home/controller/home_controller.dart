import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final TextEditingController firstNameController = TextEditingController();
  final FocusNode firstFocus = FocusNode();

  final TextEditingController lastNameController = TextEditingController();
  final FocusNode lastFocus = FocusNode();

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    firstFocus.dispose();
    lastFocus.dispose();
    super.onClose();
  }
}
