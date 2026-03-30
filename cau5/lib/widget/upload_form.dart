import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/upload_model.dart';
import '../utils/validator_utils.dart';

class UploadForm extends StatefulWidget {
  const UploadForm({super.key});

  @override
  State<UploadForm> createState() => _UploadFormState();
}

class _UploadFormState extends State<UploadForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  final UploadModel _model = UploadModel();
  bool _fileError = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _model.fileName = result.files.first.name;
        _fileError = false;
      });
    }
  }

  void _onSubmit() {
    final formValid = _formKey.currentState!.validate();
    setState(() {
      _fileError = !_model.hasFile;
    });

    if (!formValid || !_model.hasFile || !_model.isConfirmed) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Nộp hồ sơ thành công! File: ${_model.fileName}'),
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(fontSize: 13, color: Colors.black54),
      hintStyle: TextStyle(color: Colors.grey.shade400),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.orange, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Họ và tên ──
            const Text('Họ và tên',
                style: TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 15)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameController,
              onChanged: (v) => setState(() => _model.fullName = v),
              validator: ValidatorUtils.validateFullName,
              decoration:
              _inputDecoration('Full Name', 'Nguyen Lan Huong'),
            ),

            const SizedBox(height: 16),

            // ── Email ──
            const Text('Email',
                style: TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 15)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _emailController,
              onChanged: (v) => setState(() => _model.email = v),
              validator: ValidatorUtils.validateEmail,
              keyboardType: TextInputType.emailAddress,
              decoration: _inputDecoration(
                  'Hint Email', 'lanhuong.nguyen@example.com'),
            ),

            const SizedBox(height: 20),

            // ── File Picker ──
            const Text('File Picker',
                style: TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 15)),
            const SizedBox(height: 4),
            const Text('CV (Định dạng: PDF, DOCX)',
                style: TextStyle(fontSize: 13, color: Colors.black54)),
            const SizedBox(height: 8),

            Row(
              children: [
                // Pick button
                OutlinedButton(
                  onPressed: _pickFile,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade500),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                  ),
                  child: const Text(
                    'Chọn Tệp CV',
                    style: TextStyle(
                        color: Colors.black87, fontSize: 14),
                  ),
                ),

                const SizedBox(width: 12),

                // File name display
                if (_model.hasFile)
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red.shade300),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.picture_as_pdf,
                              color: Colors.red, size: 18),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              _model.fileName!,
                              style: const TextStyle(fontSize: 13),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),

            // File error
            if (_fileError)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  'Vui lòng upload CV của bạn!',
                  style: TextStyle(
                      color: Colors.red.shade600, fontSize: 13),
                ),
              ),

            const SizedBox(height: 16),

            // ── Checkbox ──
            Row(
              children: [
                Checkbox(
                  value: _model.isConfirmed,
                  onChanged: (v) =>
                      setState(() => _model.isConfirmed = v ?? false),
                  activeColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3)),
                ),
                const Expanded(
                  child: Text(
                    'Tôi xác nhận thông tin là chính xác.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ── Submit ──
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _onSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Nộp Hồ Sơ',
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
      ),
    );
  }
}
