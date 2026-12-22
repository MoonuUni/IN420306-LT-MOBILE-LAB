import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/user_model.dart';

/// Values collected by the bottom sheet form.
class UserFormInput {
  final String name;
  final String email;
  final int age;

  const UserFormInput({
    required this.name,
    required this.email,
    required this.age,
  });
}

/// Opens the add/edit form. Returns null when the user cancels.
Future<UserFormInput?> showUserFormSheet(
  BuildContext context, {
  UserModel? initial,
}) {
  return showModalBottomSheet<UserFormInput>(
    context: context,
    isScrollControlled: true, // lets the sheet move above the keyboard
    showDragHandle: true,
    builder: (_) => UserFormSheet(initial: initial),
  );
}

class UserFormSheet extends StatefulWidget {
  final UserModel? initial;

  const UserFormSheet({super.key, this.initial});

  @override
  State<UserFormSheet> createState() => _UserFormSheetState();
}

class _UserFormSheetState extends State<UserFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _ageController;

  bool get _isEditing => widget.initial != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initial?.name);
    _emailController = TextEditingController(text: widget.initial?.email);
    _ageController = TextEditingController(
      text: widget.initial?.age.toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      UserFormInput(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        age: int.parse(_ageController.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottomInset),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _isEditing ? 'Sửa người dùng' : 'Thêm người dùng',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Họ tên',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Vui lòng nhập họ tên' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final text = v?.trim() ?? '';
                if (text.isEmpty) return 'Vui lòng nhập email';
                if (!RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(text)) {
                  return 'Email không hợp lệ';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Tuổi',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final age = int.tryParse(v ?? '');
                if (age == null) return 'Vui lòng nhập tuổi';
                if (age < 1 || age > 120) return 'Tuổi phải từ 1 đến 120';
                return null;
              },
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _save,
              icon: Icon(_isEditing ? Icons.save : Icons.add),
              label: Text(_isEditing ? 'Lưu thay đổi' : 'Thêm'),
            ),
          ],
        ),
      ),
    );
  }
}
