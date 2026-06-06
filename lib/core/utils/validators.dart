class Validators {

  //  email regex references by stack overflow

  static String email(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }

    return "Pass";
  }

  static String password(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }


    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return 'Pass';
  }


  static String name(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }


    if (value.length < 3) {
      return 'name must be at least 3 characters';
    }

    return 'Pass';
  }

}

