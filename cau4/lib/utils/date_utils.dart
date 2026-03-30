class AppDateUtils {
  static bool isPastDate(DateTime date) {
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final selectedOnly = DateTime(date.year, date.month, date.day);
    return selectedOnly.isBefore(todayOnly);
  }
}