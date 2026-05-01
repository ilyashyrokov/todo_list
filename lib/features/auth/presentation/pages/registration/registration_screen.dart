import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/buttons/custom_text_button.dart';
import 'package:todo_list/core/ui/buttons/primary_button.dart';
import 'package:todo_list/core/ui/inputs/app_input.dart';
import 'package:todo_list/features/auth/presentation/pages/login/login_screen.dart';
import 'package:todo_list/features/auth/presentation/pages/registration/get_started_screen.dart';
import 'package:todo_list/features/auth/presentation/provider/auth_provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _isNameValid = false;
  bool _isEmailValid = false;
  bool _isPasswordValid = false;
  bool _isConfirmValid = false;

  bool get _isFormValid =>
      _isNameValid && _isEmailValid && _isPasswordValid && _isConfirmValid;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray200,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Mask group.png',
              fit: BoxFit.fitWidth,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppValues.containerRadius),
                    topRight: Radius.circular(AppValues.containerRadius),
                  ),
                ),
                padding: AppValues.authScreenPadding,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Registration',
                      style: AppTextStyles.title1.copyWith(
                        color: AppColors.gray800,
                      ),
                    ),
                    const SizedBox(height: 28),
                    AppInput(
                      type: AppInputType.name,
                      controller: _nameController,
                      onValidated: (valid) =>
                          setState(() => _isNameValid = valid),
                    ),
                    const SizedBox(height: 28),
                    AppInput(
                      type: AppInputType.email,
                      controller: _emailController,
                      onValidated: (valid) =>
                          setState(() => _isEmailValid = valid),
                    ),
                    const SizedBox(height: 28),
                    AppInput(
                      type: AppInputType.password,
                      controller: _passwordController,
                      onValidated: (valid) =>
                          setState(() => _isPasswordValid = valid),
                    ),
                    const SizedBox(height: 28),
                    AppInput(
                      type: AppInputType.passwordConfirm,
                      compareController: _passwordController,
                      onValidated: (valid) =>
                          setState(() => _isConfirmValid = valid),
                    ),
                    const SizedBox(height: 42),
                    PrimaryButton(
                      onPressed: () async {
                        if (_isFormValid) {
                          await StateProvider.read<AuthProvider>(
                            context,
                          ).signUp(
                            _nameController.text,
                            _emailController.text,
                            _passwordController.text,
                          );
                          if (!context.mounted) return;

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GetStartedScreen(),
                            ),
                          );
                        }
                      },
                      label: 'Register',
                      size: ButtonSize.large,
                      isDisabled: !_isFormValid,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: AppTextStyles.body1.copyWith(
                            color: AppColors.gray700,
                          ),
                        ),
                        const SizedBox(width: 8),
                        CustomTextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                          label: 'Log in',
                          isDisabled: false,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
