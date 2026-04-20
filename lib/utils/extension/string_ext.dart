extension StringExtension on String {
  /// Capitalize the whole sentence
  String capitalize() {
    List result = [];
    List wordList = substring(0).split(' ');
    for (var word in wordList) {
      word.toString().isNotEmpty
          ? result.add(
            "${word[0].toUpperCase()}${word.substring(1).toLowerCase()}",
          )
          : null;
    }
    return result.join(" ");
  }

  /// Capitalize the whole sentence
  String capitalizeUnderScore() {
    List result = [];
    List wordList = substring(0).split('_');
    for (var word in wordList) {
      word.toString().isNotEmpty
          ? result.add(
            "${word[0].toUpperCase()}${word.substring(1).toLowerCase()}",
          )
          : null;
    }
    return result.join(" ");
  }

  String cardFormat() {
    String number = substring(0);
    List result = [];
    for (var i = 0; i < number.length; i += 4) {
      result.add(number.substring(i, i + 4));
    }
    return result.join(' ');
  }

  /// This check whether the email is valid or not
  ///
  /// using Regular Expression
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }

  bool isValidGstin() {
    return RegExp(
      r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$',
    ).hasMatch(this);
  }
}
