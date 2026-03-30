class InterestItem {
  final String label;
  final String sublabel;
  bool isChecked;

  InterestItem({
    required this.label,
    required this.sublabel,
    this.isChecked = false,
  });

  static List<InterestItem> getDefaults() {
    return [
      InterestItem(label: 'Phim ảnh', sublabel: 'Movies', isChecked: true),
      InterestItem(label: 'Thể thao', sublabel: 'Sports', isChecked: true),
      InterestItem(label: 'Âm nhạc', sublabel: 'Music', isChecked: true),
      InterestItem(label: 'Du lịch', sublabel: 'Travel', isChecked: true),
    ];
  }
}

class SatisfactionItem {
  final String label;
  final String sublabel;

  const SatisfactionItem({required this.label, required this.sublabel});

  static List<SatisfactionItem> getDefaults() {
    return const [
      SatisfactionItem(label: 'Hài lòng', sublabel: 'Satisfied'),
      SatisfactionItem(label: 'Bình thường', sublabel: 'Neutral'),
      SatisfactionItem(label: 'Chưa hài lòng', sublabel: 'Unsatisfied'),
    ];
  }
}

class SurveyModel {
  List<InterestItem> interests;
  String? satisfaction;
  String notes;

  SurveyModel({
    required this.interests,
    this.satisfaction,
    this.notes = '',
  });

  bool get hasAtLeastOneInterest =>
      interests.any((i) => i.isChecked);
}