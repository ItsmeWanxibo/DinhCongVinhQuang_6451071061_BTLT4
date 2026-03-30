import 'package:flutter/material.dart';
import '../models/survey_model.dart';
import '../utils/validator_utils.dart';

class SurveyForm extends StatefulWidget {
  const SurveyForm({super.key});

  @override
  State<SurveyForm> createState() => _SurveyFormState();
}

class _SurveyFormState extends State<SurveyForm> {
  final _notesController = TextEditingController();
  bool _showValidateError = false;

  final SurveyModel _model = SurveyModel(
    interests: InterestItem.getDefaults(),
    satisfaction: 'Hài lòng',
  );

  final List<SatisfactionItem> _satisfactions =
  SatisfactionItem.getDefaults();

  final Map<String, IconData> _interestIcons = {
    'Phim ảnh': Icons.movie,
    'Thể thao': Icons.sports_basketball,
    'Âm nhạc': Icons.music_note,
    'Du lịch': Icons.luggage,
  };

  final Map<String, IconData> _satisfactionIcons = {
    'Hài lòng': Icons.sentiment_satisfied,
    'Bình thường': Icons.sentiment_neutral,
    'Chưa hài lòng': Icons.sentiment_dissatisfied,
  };

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    setState(() {
      _showValidateError = !_model.hasAtLeastOneInterest;
    });

    if (!_model.hasAtLeastOneInterest) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gửi khảo sát thành công!'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _sectionHeader(String title, String subtitle) {
    return Container(
      width: double.infinity,
      color: Colors.grey.shade100,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            TextSpan(
              text: ' ($subtitle)',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── SỞ THÍCH ──
        _sectionHeader('SỞ THÍCH', 'INTERESTS'),
        ..._model.interests.map((item) {
          return CheckboxListTile(
            value: item.isChecked,
            onChanged: (v) {
              setState(() {
                item.isChecked = v ?? false;
                if (item.isChecked) _showValidateError = false;
              });
            },
            title: Row(
              children: [
                Icon(
                  _interestIcons[item.label] ?? Icons.star,
                  size: 20,
                  color: Colors.black54,
                ),
                const SizedBox(width: 8),
                Text(
                  '${item.label} (${item.sublabel})',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            activeColor: Colors.blue,
            controlAffinity: ListTileControlAffinity.trailing,
            dense: true,
          );
        }),

        // Validate error
        if (_showValidateError)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Row(
              children: [
                const Icon(Icons.error, color: Colors.red, size: 18),
                const SizedBox(width: 8),
                Text(
                  ValidatorUtils.validateInterests(false)!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

        // ── MỨC ĐỘ HÀI LÒNG ──
        _sectionHeader('MỨC ĐỘ HÀI LÒNG', 'SATISFACTION LEVEL'),
        ..._satisfactions.map((item) {
          return RadioListTile<String>(
            value: item.label,
            groupValue: _model.satisfaction,
            onChanged: (v) => setState(() => _model.satisfaction = v),
            title: Row(
              children: [
                Icon(
                  _satisfactionIcons[item.label] ?? Icons.sentiment_neutral,
                  size: 20,
                  color: Colors.black54,
                ),
                const SizedBox(width: 8),
                Text(
                  '${item.label} (${item.sublabel})',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            activeColor: Colors.blue,
            dense: true,
          );
        }),

        // ── GHI CHÚ THÊM ──
        _sectionHeader('GHI CHÚ THÊM', 'ADDITIONAL NOTES'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: _notesController,
            onChanged: (v) => _model.notes = v,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Ghi chú thêm...',
              hintStyle:
              TextStyle(color: Colors.grey.shade400, fontSize: 14),
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide:
                const BorderSide(color: Colors.blue, width: 1.5),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Submit button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _onSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Gửi Khảo Sát',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
