import 'package:flutter/material.dart';

class AppointmentModel {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String? selectedService;

  AppointmentModel();

  bool get isDateValid {
    if (selectedDate == null) return false;
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final selectedOnly = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
    );
    return !selectedOnly.isBefore(todayOnly);
  }

  bool get isFormValid =>
      selectedDate != null &&
          isDateValid &&
          selectedTime != null &&
          selectedService != null;

  String get dateDisplay {
    if (selectedDate == null) return 'Select Date';
    return '${selectedDate!.day.toString().padLeft(2, '0')}/'
        '${selectedDate!.month.toString().padLeft(2, '0')}/'
        '${selectedDate!.year}';
  }

  String get timeDisplay {
    if (selectedTime == null) return 'Chọn giờ';
    final h = selectedTime!.hour.toString().padLeft(2, '0');
    final m = selectedTime!.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  static List<String> getServices() {
    return [
      'Kiểm tra tổng quát',
      'Dịch vụ 2',
      'Dịch vụ 3',
      'Dịch vụ 4',
    ];
  }
}