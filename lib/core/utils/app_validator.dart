import 'package:app_descuento_virtual/core/constants/app_strings.dart';

class AppValidator {
  AppValidator._();

  static String? required(String? value, String message) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  static String? title(String? value) {
    return required(value, AppStrings.titleRequired);
  }

  static String? description(String? value) {
    return required(value, AppStrings.descriptionRequired);
  }

  static String? store(String? value) {
    return required(value, AppStrings.storeRequired);
  }

  static String? coupon(String? value) {
    return required(value, AppStrings.couponRequired);
  }

  static String? discountPercent(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.discountRequired;
    }

    final percent = double.tryParse(value.trim());

    if (percent == null) {
      return 'Ingresa un número válido';
    }

    if (percent <= 0 || percent > 100) {
      return 'El descuento debe estar entre 1 y 100';
    }

    return null;
  }
}