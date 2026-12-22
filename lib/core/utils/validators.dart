class Validators {
  Validators._();

  static String? requiredField(String? value, String message) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  static String? email(String? value, String emptyMsg, String invalidMsg) {
    if (value == null || value.trim().isEmpty) {
      return emptyMsg;
    }
    final emailRegex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return invalidMsg;
    }
    return null;
  }

  static String? password(String? value, String emptyMsg, String shortMsg) {
    if (value == null || value.isEmpty) {
      return emptyMsg;
    }
    if (value.length < 6) {
      return shortMsg;
    }
    return null;
  }

  static String? confirmPassword(
    String? value,
    String original,
    String emptyMsg,
    String mismatchMsg,
  ) {
    if (value == null || value.isEmpty) {
      return emptyMsg;
    }
    if (value != original) {
      return mismatchMsg;
    }
    return null;
  }
}
