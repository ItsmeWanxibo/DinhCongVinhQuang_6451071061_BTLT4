import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/profile_model.dart';
import '../utils/validator_utils.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  final ProfileModel _model = ProfileModel();

  final List<String> _genders = ['Nam', 'Nữ', 'Khác'];
  final List<String> _maritalStatuses = ['Độc thân', 'Kết hôn', 'Ly hôn'];

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Lưu thành công! ${_model.fullName}, ${_model.age} tuổi',
          ),
          backgroundColor: Colors.teal,
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(color: Colors.black87, fontSize: 14),
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.grey),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.teal, width: 2),
      ),
      errorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Full name
            TextFormField(
              controller: _nameController,
              onChanged: (v) => setState(() => _model.fullName = v),
              validator: ValidatorUtils.validateFullName,
              decoration: _inputDecoration('Họ và tên', 'Nhập tên của bạn'),
            ),

            const SizedBox(height: 16),

            // Age
            TextFormField(
              controller: _ageController,
              onChanged: (v) => setState(() => _model.age = v),
              validator: ValidatorUtils.validateAge,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: _inputDecoration('Tuổi', 'Nhập tuổi của bạn'),
            ),

            const SizedBox(height: 16),

            // Gender dropdown
            const Text(
              'Giới tính',
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
            DropdownButtonFormField<String>(
              value: _model.gender,
              decoration: const InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.teal, width: 2),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
              items: _genders
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) => setState(() => _model.gender = v!),
            ),

            const SizedBox(height: 16),

            // Marital status radio
            const Text(
              'Tình trạng hôn nhân',
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 4),
            ..._maritalStatuses.map(
                  (status) => RadioListTile<String>(
                value: status,
                groupValue: _model.maritalStatus,
                onChanged: (v) => setState(() => _model.maritalStatus = v!),
                title: Text(status, style: const TextStyle(fontSize: 14)),
                activeColor: Colors.teal,
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(
                  horizontal: -4,
                  vertical: -2,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Income slider
            const Text(
              'Mức thu nhập',
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 4),
            Center(
              child: Text(
                _model.incomeDisplay,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Slider(
              value: _model.income,
              min: 0,
              max: 30,
              divisions: 30,
              activeColor: Colors.teal,
              inactiveColor: Colors.grey.shade300,
              onChanged: (v) => setState(() => _model.income = v),
            ),
            // Slider labels
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('0\ntr VND',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Colors.black54)),
                  Text('10\ntr VND',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Colors.black54)),
                  Text('20\ntr VND',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Colors.black54)),
                  Text('30\ntr VND',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Colors.black54)),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Submit button
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: _onSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(16),
                ),
                child: const Icon(Icons.save, color: Colors.white),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
