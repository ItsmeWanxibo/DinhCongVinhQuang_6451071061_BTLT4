class UploadModel {
  String fullName;
  String email;
  String? fileName;
  bool isConfirmed;

  UploadModel({
    this.fullName = '',
    this.email = '',
    this.fileName,
    this.isConfirmed = false,
  });

  bool get isNameValid => fullName.trim().isNotEmpty;

  bool get isEmailValid {
    final regex = RegExp(r'^[\w.-]+@[\w.-]+\.\w{2,}$');
    return regex.hasMatch(email.trim());
  }

  bool get hasFile => fileName != null && fileName!.isNotEmpty;

  bool get isFormValid =>
      isNameValid && isEmailValid && hasFile && isConfirmed;
}