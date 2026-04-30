import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/theme/button_size.dart';
import 'package:todo_list/core/ui/buttons/custom_text_button.dart';
import 'package:todo_list/core/ui/buttons/primary_button.dart';
import 'package:todo_list/core/ui/inputs/app_input.dart';
import 'package:todo_list/features/auth/presentation/pages/registration/registration_screen.dart';
import 'package:todo_list/features/auth/presentation/provider/auth_provider.dart';
import 'package:todo_list/features/main_screen/presentation/pages/main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _isEmailValid = false;
  bool _isPasswordValid = false;

  bool get _isFormValid => _isEmailValid && _isPasswordValid;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = StateProvider.watch<AuthProvider>(context);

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
                      'Log in',
                      style: AppTextStyles.title1.copyWith(
                        color: AppColors.gray800,
                      ),
                    ),
                    const SizedBox(height: 34),
                    AppInput(
                      type: AppInputType.email,
                      controller: _emailController,
                      onValidated: (valid) =>
                          setState(() => _isEmailValid = valid),
                    ),
                    const SizedBox(height: 34),
                    AppInput(
                      type: AppInputType.password,
                      controller: _passwordController,
                      onValidated: (valid) =>
                          setState(() => _isPasswordValid = valid),
                    ),
                    const SizedBox(height: 42),
                    PrimaryButton(
                      isLoading: authProvider.isLoading,
                      onPressed: () async {
                        if (_isFormValid) {
                          final success =
                              await StateProvider.read<AuthProvider>(
                                context,
                              ).login(
                                _emailController.text,
                                _passwordController.text,
                              );
                          if (!context.mounted) return;

                          if (success) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MainScreen(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Invalid email or password'),
                                backgroundColor: AppColors.error,
                              ),
                            );
                          }
                        }
                      },
                      label: 'Confirm',
                      size: ButtonSize.large,
                      isDisabled: !_isFormValid,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don’t have an account?',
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
                                builder: (context) =>
                                    const RegistrationScreen(),
                              ),
                            );
                          },
                          label: 'Sign up',
                          isDisabled: false,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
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
