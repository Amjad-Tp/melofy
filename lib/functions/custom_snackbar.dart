import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:melofy/functions/constants.dart';

void customSnackBar(String message) {
  Get.rawSnackbar(
    maxWidth: 500,
    messageText: Text(
      message,
      style: const TextStyle(fontSize: 13, color: whiteColor),
    ),
    backgroundColor: richPurple,
    borderRadius: 5,
    mainButton: TextButton(
      onPressed: () => Get.back(),
      child: Text('OK', style: const TextStyle(color: whiteColor)),
    ),
    duration: const Duration(seconds: 2),
    margin: const EdgeInsets.all(20),
  );
}
