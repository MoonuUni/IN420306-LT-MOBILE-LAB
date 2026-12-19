// Radio.groupValue/onChanged are deprecated in newer Flutter (RadioGroup),
// kept here for compatibility with older SDKs used in the lab room.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

enum Gender { male, female }

/// Step 3: a validated user information form.
class UserFormScreen extends StatefulWidget {
  const UserFormScreen({super.key});

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _dobController = TextEditingController();

  Gender _gender = Gender.male;
  double _age = 18;
  DateTime? _dob;

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  /// Required rule from the lab spec: more than 3 characters.
  String? _minLengthValidator(String? value, String fieldName) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Vui lòng nhập $fieldName';
    if (text.length <= 3) return '$fieldName phải nhiều hơn 3 ký tự';
    return null;
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dob ?? DateTime(now.year - 18),
      firstDate: DateTime(1900),
      lastDate: now,
      helpText: 'Chọn ngày sinh',
    );
    if (picked == null) return;
    setState(() {
      _dob = picked;
      _dobController.text =
          '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/${picked.year}';
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final fullName =
        '${_lastNameController.text.trim()} ${_firstNameController.text.trim()}';
    final genderLabel = _gender == Gender.male ? 'Nam' : 'Nữ';

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chúc mừng!'),
        content: Text(
          'Đã lưu thông tin thành công.\n\n'
          'Họ tên: $fullName\n'
          'Giới tính: $genderLabel\n'
          'Tuổi: ${_age.round()}\n'
          'Ngày sinh: ${_dobController.text}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    _resetForm();
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _lastNameController.clear();
    _firstNameController.clear();
    _dobController.clear();
    setState(() {
      _gender = Gender.male;
      _age = 18;
      _dob = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Thông tin người dùng',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),

            // Last name + first name split evenly with Expanded.
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Họ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => _minLengthValidator(v, 'Họ'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'Tên',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => _minLengthValidator(v, 'Tên'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Text('Giới tính', style: TextStyle(fontSize: 16)),
            Row(
              children: [
                Radio<Gender>(
                  value: Gender.male,
                    groupValue: _gender,
                    onChanged: (v) => setState(() => _gender = v!),
                ),
                const Text('Nam'),
                const SizedBox(width: 24),
                Radio<Gender>(
                  value: Gender.female,
                    groupValue: _gender,
                    onChanged: (v) => setState(() => _gender = v!),
                ),
                const Text('Nữ'),
              ],
            ),
            const SizedBox(height: 12),

            Text('Độ tuổi: ${_age.round()}', style: const TextStyle(fontSize: 16)),
            Slider(
              value: _age,
              min: 0,
              max: 100,
              divisions: 100,
              label: _age.round().toString(),
              onChanged: (v) => setState(() => _age = v),
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _dobController,
              readOnly: true,
              onTap: _pickDate,
              decoration: InputDecoration(
                labelText: 'Ngày sinh',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: _pickDate,
                ),
              ),
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Vui lòng chọn ngày sinh' : null,
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check),
                label: const Text('Gửi thông tin'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
