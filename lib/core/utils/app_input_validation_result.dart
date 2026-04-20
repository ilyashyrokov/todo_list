import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/inputs/app_input.dart';

class AppInputValidationResult {
  final String? errorText;
  final bool isValid;

  const AppInputValidationResult({
    required this.errorText,
    required this.isValid,
  });
}

class AppInputValidator {
  static AppInputValidationResult validate({
    required AppInputType type,
    required String value,
    required bool required,
    TextEditingController? compareController,
  }) {
    String? error;

    switch (type) {
      case AppInputType.email:
        if (required && value.isEmpty) {
          error = 'Enter your e-mail';
        } else if (value.isNotEmpty) {
          final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
          if (!emailRegex.hasMatch(value)) {
            error = 'Enter correct e-mail';
          }
        }
        break;

      case AppInputType.password:
        if (required && value.isEmpty) {
          error = 'Enter your password';
        } else if (value.isNotEmpty && value.length < 6) {
          error = 'Password must be at least 6 characters';
        }
        break;

      case AppInputType.passwordConfirm:
        if (required && value.isEmpty) {
          error = 'Confirm your password';
        } else if (value.isNotEmpty &&
            compareController != null &&
            value != compareController.text) {
          error = 'Passwords do not match';
        }
        break;

      case AppInputType.name:
        if (required && value.isEmpty) {
          error = 'Enter your name';
        }
        break;
    }

    final bool isValid = error == null && (required ? value.isNotEmpty : true);

    return AppInputValidationResult(
      errorText: error,
      isValid: isValid,
    );
  }
}