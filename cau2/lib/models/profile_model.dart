class ProfileModel {
  String fullName;
  String age;
  String gender;
  String maritalStatus;
  double income;

  ProfileModel({
    this.fullName = '',
    this.age = '',
    this.gender = 'Nam',
    this.maritalStatus = 'Độc thân',
    this.income = 15,
  });

  bool get isAgeValid {
    final parsed = int.tryParse(age);
    return parsed != null && parsed > 0;
  }

  bool get isNameValid => fullName.trim().isNotEmpty;

  String get incomeDisplay =>
      'Mức: ${income.toStringAsFixed(0)} tr VND';
}