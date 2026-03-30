class ValidatorUtils {
  static String? validateInterests(bool hasSelected) {
    if (!hasSelected) {
      return 'Bạn phải chọn ít nhất 1 sở thích';
    }
    return null;
  }
}