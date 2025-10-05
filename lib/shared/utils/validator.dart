class Validator {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    // Simple email regex
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    } else if (value.isEmpty) {
      return 'Please enter your email';
    } else if (!value.endsWith("@gmail.com")) {
      return "please enter valid email address";
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value!.isEmpty) {
      return "please enter your password";
    } else if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return "Password should contain special chracter";
    } else if (!value.contains(RegExp(r'[A-Z]'))) {
      return "password should contain uppercase character";
    } else if (!value.contains(RegExp(r'[a-z]'))) {
      return "password should contain lowercase character";
    } else if (!value.contains(RegExp(r'[\d]'))) {
      return "password should contain numbers";
    } else if (value.length < 8) {
      return "password should be 8 chracters or more";
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  static String? validateMobileNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your mobile number';
    }
    // Simple mobile number regex (10 digits)
    final mobileRegex = RegExp(r'^\d{11}$');
    if (!mobileRegex.hasMatch(value)) {
      return 'Please enter a valid 10-digit mobile number';
    }
    return null;
  }
}
