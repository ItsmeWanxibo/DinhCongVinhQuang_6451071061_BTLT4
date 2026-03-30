import 'package:flutter/material.dart';
import '../models/register_model.dart';
import '../utils/validator_utils.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final RegisterModel _model = RegisterModel();

  bool _obscurePassword = true;
  bool _fullNameValid = false;
  bool _emailValid = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onFullNameChanged(String value) {
    setState(() {
      _model.fullName = value;
      _fullNameValid = _model.isFullNameValid;
    });
  }

  void _onEmailChanged(String value) {
    setState(() {
      _model.email = value;
      _emailValid = _model.isEmailValid;
    });
  }

  void _onPasswordChanged(String value) {
    setState(() {
      _model.password = value;
    });
  }

  void _onAgreedChanged(bool? value) {
    setState(() {
      _model.isAgreed = value ?? false;
    });
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate() && _model.isAgreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),

            // Avatar + login link
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 80),
                const Icon(Icons.account_circle,
                    size: 80, color: Colors.black54),
                SizedBox(
                  width: 80,
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'Đã có tài khoản?\nĐăng nhập',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Text(
              'Account Circle',
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),

            const SizedBox(height: 24),

            // Full name field
            TextFormField(
              controller: _fullNameController,
              onChanged: _onFullNameChanged,
              validator: ValidatorUtils.validateFullName,
              decoration: InputDecoration(
                labelText: 'Họ và tên',
                hintText: 'Nguyen Van A',
                suffixIcon: _fullNameValid
                    ? const Icon(Icons.check, color: Colors.orange)
                    : null,
                labelStyle: const TextStyle(color: Colors.orange),
                enabledBorder: _border(Colors.orange.shade300),
                focusedBorder: _border(Colors.orange),
                errorBorder: _border(Colors.red),
                focusedErrorBorder: _border(Colors.red),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            // Email field
            TextFormField(
              controller: _emailController,
              onChanged: _onEmailChanged,
              validator: ValidatorUtils.validateEmail,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'example@domain.com',
                suffixIcon: _emailValid
                    ? const Icon(Icons.check, color: Colors.orange)
                    : null,
                labelStyle: const TextStyle(color: Colors.orange),
                enabledBorder: _border(Colors.orange.shade300),
                focusedBorder: _border(Colors.orange),
                errorBorder: _border(Colors.red),
                focusedErrorBorder: _border(Colors.red),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            // Password field
            TextFormField(
              controller: _passwordController,
              onChanged: _onPasswordChanged,
              validator: ValidatorUtils.validatePassword,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: 'Mật khẩu',
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                ),
                labelStyle: const TextStyle(color: Colors.teal),
                enabledBorder: _border(Colors.teal.shade300),
                focusedBorder: _border(Colors.teal),
                errorBorder: _border(Colors.red),
                focusedErrorBorder: _border(Colors.red),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 12),

            // Checkbox
            Row(
              children: [
                Checkbox(
                  value: _model.isAgreed,
                  onChanged: _onAgreedChanged,
                  activeColor: Colors.orange,
                ),
                const Expanded(
                  child: Text(
                    'Tôi đồng ý với các Điều khoản & Chính sách',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Submit button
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Đăng Ký',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      _model.isFormValid ? Icons.check : Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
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