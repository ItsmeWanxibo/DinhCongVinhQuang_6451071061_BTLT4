class RegisterModel {
  String fullName;
  String email;
  String password;
  bool isAgreed;

  RegisterModel({
    this.fullName = '',
    this.email = '',
    this.password = '',
    this.isAgreed = false,
  });

  bool get isFullNameValid => fullName.trim().isNotEmpty;

  bool get isEmailValid {
    final regex = RegExp(r'^[\w.-]+@[\w.-]+\.\w{2,}$');
    return regex.hasMatch(email.trim());
  }

  bool get isPasswordValid => password.isNotEmpty;

  bool get isFormValid =>
      isFullNameValid && isEmailValid && isPasswordValid && isAgreed;
}