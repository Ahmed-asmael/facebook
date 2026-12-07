class Validators {
  static String? email(String? value) {
    final text = value?.trim() ?? '';
    final regex = RegExp(r'^[\w.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');
    if (!regex.hasMatch(text)) {
      return 'Invalid Email';
    }
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.length < 8) {
      return 'Password Should Be At Least 8 Characters';
    }
    if (!RegExp(r'[A-Z]').hasMatch(text)) {
      return 'Password Should Contain Uppercase Letters';
    }
    if (!RegExp(r'[a-z]').hasMatch(text)) {
      return 'Password Should Contain Lowercase Letters';
    }
    if (!RegExp(r'[0-9]').hasMatch(text)) {
      return 'Password Should Contain Numbers';
    }
    if (!RegExp(r'[^A-Za-z0-9]').hasMatch(text)) {
      return 'Password Should Contain Special Characters';
    }
    return null;
  }
}