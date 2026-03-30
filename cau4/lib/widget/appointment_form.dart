import 'package:flutter/material.dart';
import '../models/appointment_model.dart';
import '../utils/date_utils.dart';

class AppointmentForm extends StatefulWidget {
  const AppointmentForm({super.key});

  @override
  State<AppointmentForm> createState() => _AppointmentFormState();
}

class _AppointmentFormState extends State<AppointmentForm> {
  final AppointmentModel _model = AppointmentModel();
  bool _datePickerOpened = false;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color, width: 1.5),
  );

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Colors.teal),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _model.selectedDate = picked;
        _datePickerOpened = true;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Colors.teal),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() => _model.selectedTime = picked);
    }
  }

  void _onSubmit() {
    if (!_model.isFormValid) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Đặt lịch thành công!\n'
              'Ngày: ${_model.dateDisplay}  Giờ: ${_model.timeDisplay}\n'
              'Dịch vụ: ${_model.selectedService}',
        ),
        backgroundColor: Colors.teal,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Widget _fieldLabel(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      label,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final bool dateInPast = _model.selectedDate != null &&
        AppDateUtils.isPastDate(_model.selectedDate!);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),

          // ── Chọn ngày ──
          _fieldLabel('Chọn ngày'),
          GestureDetector(
            onTap: _pickDate,
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(
                  color: dateInPast ? Colors.red : Colors.grey.shade400,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _model.dateDisplay,
                    style: TextStyle(
                      fontSize: 15,
                      color: _model.selectedDate == null
                          ? Colors.grey.shade500
                          : Colors.black87,
                    ),
                  ),
                  Icon(Icons.calendar_today,
                      color: Colors.grey.shade600, size: 20),
                ],
              ),
            ),
          ),

          // Date error
          if (dateInPast)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    'Ngày không hợp lệ (trong quá khứ)',
                    style: TextStyle(
                      color: Colors.red.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 20),

          // ── Chọn giờ ──
          _fieldLabel('Chọn giờ'),
          GestureDetector(
            onTap: _pickTime,
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.grey.shade400, width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _model.timeDisplay,
                    style: TextStyle(
                      fontSize: 15,
                      color: _model.selectedTime == null
                          ? Colors.grey.shade500
                          : Colors.black87,
                    ),
                  ),
                  Icon(Icons.access_time,
                      color: Colors.grey.shade600, size: 20),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ── Chọn dịch vụ ──
          _fieldLabel('Chọn dịch vụ'),
          DropdownButtonFormField<String>(
            value: _model.selectedService,
            hint: const Text('Chọn dịch vụ'),
            decoration: InputDecoration(
              enabledBorder: _border(Colors.grey.shade400),
              focusedBorder: _border(Colors.teal),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            ),
            items: AppointmentModel.getServices()
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (v) => setState(() => _model.selectedService = v),
          ),

          const SizedBox(height: 32),

          // ── Submit button ──
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _model.isFormValid ? _onSubmit : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                disabledBackgroundColor: Colors.orange.shade200,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Xác nhận Đặt lịch',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
