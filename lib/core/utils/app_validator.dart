class AppValidator {
  static bool isEmail(String emailValue) {
    return RegExp(
      r"^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$",
    ).hasMatch(emailValue);
  }

  static bool isPassword(String passwordValue) {
    return RegExp(r"^.{6,}$").hasMatch(passwordValue);
  }
}
