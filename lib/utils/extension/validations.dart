class Validations {
  Validations._();

  static String? emptyCheck(dynamic input) {
    if (input == null || input.isEmpty) {
      return '* required';
    } else {
      return null;
    }
  }

  static String? emailCheck(String? input) {
    if (input == null || input.isEmpty) {
      return '* required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(input)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? mobileCheck(String? input) {
    if (input == null || input.isEmpty) {
      return '* required';
    }
    final mobileRegex = RegExp(r'^\d{10}$');
    if (!mobileRegex.hasMatch(input)) {
      return 'Enter a valid 10-digit number';
    }
    return null;
  }
}

