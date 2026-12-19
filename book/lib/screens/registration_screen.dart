import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  static const _brown = Color(0xFF4A3525);
  static const _orange = Color(0xFFC86428);
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmation = true;

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String hint, {Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF8A8178), fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _orange, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
      ),
    );
  }

  Widget _passwordToggle({required bool confirmation}) {
    final obscure = confirmation ? _obscureConfirmation : _obscurePassword;
    return IconButton(
      tooltip: obscure ? 'إظهار كلمة المرور' : 'إخفاء كلمة المرور',
      onPressed: () => setState(() {
        if (confirmation) {
          _obscureConfirmation = !_obscureConfirmation;
        } else {
          _obscurePassword = !_obscurePassword;
        }
      }),
      icon: Icon(
        obscure ? Icons.visibility_off : Icons.visibility,
        color: const Color(0xFF8A8178),
        size: 21,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/background.jpg', fit: BoxFit.cover),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final height = constraints.maxHeight;
                  return SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: height),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          children: [
                            SizedBox(height: height * 0.34),
                            _buildForm(),
                            SizedBox(height: height * 0.16),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'إنشاء حساب جديد',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _brown,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _nameController,
            textAlign: TextAlign.right,
            textInputAction: TextInputAction.next,
            decoration: _inputDecoration('الاسم الكامل'),
            // Basic validation: require a non-empty full name.
            validator: (value) => value == null || value.trim().isEmpty
                ? 'يرجى إدخال الاسم الكامل'
                : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _contactController,
            textAlign: TextAlign.right,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.emailAddress,
            decoration: _inputDecoration('رقم الهاتف أو البريد الإلكتروني'),
            // Basic validation: require a phone number or email address.
            validator: (value) => value == null || value.trim().isEmpty
                ? 'يرجى إدخال رقم الهاتف أو البريد الإلكتروني'
                : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _passwordController,
            textAlign: TextAlign.right,
            textInputAction: TextInputAction.next,
            obscureText: _obscurePassword,
            decoration: _inputDecoration(
              'كلمة المرور',
              suffixIcon: _passwordToggle(confirmation: false),
            ),
            // Basic validation: password is required and at least 6 characters.
            validator: (value) => value == null || value.length < 6
                ? 'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل'
                : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _confirmPasswordController,
            textAlign: TextAlign.right,
            textInputAction: TextInputAction.done,
            obscureText: _obscureConfirmation,
            onFieldSubmitted: (_) => _submit(),
            decoration: _inputDecoration(
              'تأكيد كلمة المرور',
              suffixIcon: _passwordToggle(confirmation: true),
            ),
            // Basic validation: confirmation must match the password.
            validator: (value) => value == null || value.isEmpty
                ? 'يرجى تأكيد كلمة المرور'
                : value != _passwordController.text
                    ? 'كلمتا المرور غير متطابقتين'
                    : null,
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: _orange,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'إنشاء حساب',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'لديك حساب بالفعل؟ ',
                style: TextStyle(color: _brown, fontSize: 14),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  foregroundColor: _orange,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'تسجيل الدخول',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('تم التحقق من البيانات')));
    }
  }
}