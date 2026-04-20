class Validations {
  Validations._();

  static String? emptyCheck(dynamic input) {
    if (input == null || input.isEmpty) {
      return '* required';
    } else {
      return null;
    }
  }
}
