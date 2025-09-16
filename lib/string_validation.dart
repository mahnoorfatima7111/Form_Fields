extension StringValidation on String? {
  bool get isDigitString =>
      this != null &&
      this!.runes.every((element) => element >= 48 && element <= 57);
  bool get isPhoneNumber => isDigitString && this!.length == 11;
  bool get isAlphabet => this!.runes.every(
    (element) =>
        (element >= 65 && element <= 90) || (element >= 97 && element <= 122),
  );
}
