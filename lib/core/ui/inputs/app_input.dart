import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/utils/app_input_suffix_button.dart';
import 'package:todo_list/core/utils/app_input_validation_result.dart';

enum AppInputType { email, password, name, passwordConfirm }

class AppInput extends StatefulWidget {
  final AppInputType type;
  final TextEditingController? controller;
  final TextEditingController? compareController;
  final String? initialValue;
  final String? hintText;
  final String? labelText;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final Function(bool)? onValidated;
  final bool autoValidate;
  final bool required;
  final FocusNode? focusNode;
  final bool disabled;

  const AppInput({
    super.key,
    required this.type,
    this.controller,
    this.compareController,
    this.initialValue,
    this.hintText,
    this.labelText,
    this.onChanged,
    this.onSubmitted,
    this.onValidated,
    this.autoValidate = false,
    this.required = true,
    this.focusNode,
    this.disabled = false,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  String? _errorText;
  bool _isValid = false;
  bool _isObscured = true;
  bool _wasTouched = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();

    _focusNode.addListener(_onFocusChange);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _validate(showError: false);
    });
  }

  void _validate({bool showError = true}) {
    if (widget.disabled) return;

    final result = AppInputValidator.validate(
      type: widget.type,
      value: _controller.text,
      required: widget.required,
      compareController: widget.compareController,
    );

    setState(() {
      _isValid = result.isValid;
      if (showError || _wasTouched) {
        _errorText = result.errorText;
      }
    });

    widget.onValidated?.call(result.isValid);
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _wasTouched = true;
      _validate();
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isPassword =
        widget.type == AppInputType.password ||
        widget.type == AppInputType.passwordConfirm;

    final bool showSuccess =
        _isValid &&
        (widget.type == AppInputType.email ||
            widget.type == AppInputType.passwordConfirm);

    final Color mainColor = widget.disabled
        ? AppColors.gray500
        : (_errorText != null
              ? AppColors.error
              : (showSuccess ? AppColors.success : AppColors.gray800));

    final Color hintColor = widget.disabled
        ? AppColors.gray500
        : AppColors.gray600;

    return SizedBox(
      width: 327.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.labelText ?? _getDefaultLabel(),
            style: AppTextStyles.headline4.copyWith(color: AppColors.gray700),
          ),
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            enabled: !widget.disabled,
            obscureText: isPassword ? _isObscured : false,
            obscuringCharacter: '*',
            cursorColor: AppColors.error,
            keyboardType: _getKeyboardType(),
            style: AppTextStyles.body2.copyWith(color: mainColor),
            onChanged: (value) {
              widget.onChanged?.call(value);
              // Валидация при вводе пароля
              if (isPassword) {
                _validate(showError: true);
              } else if (_wasTouched) {
                _validate(showError: true);
              }
            },
            onSubmitted: widget.onSubmitted,
            decoration: InputDecoration(
              hintText: widget.hintText ?? _getDefaultHint(),
              labelText: null,
              floatingLabelBehavior: FloatingLabelBehavior.never,
              errorText: null,
              isDense: true,
              contentPadding: const EdgeInsets.only(top: 8, bottom: 8),
              hintStyle: AppTextStyles.body2.copyWith(color: hintColor),
              disabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.gray500),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: _errorText != null
                      ? AppColors.error
                      : showSuccess
                      ? AppColors.success
                      : AppColors.gray600,
                  width: 1.0,
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: _errorText != null
                      ? AppColors.error
                      : showSuccess
                      ? AppColors.success
                      : AppColors.gray800,
                  width: 1.0,
                ),
              ),
              suffixIcon: AppInputSuffixIcon(
                disabled: widget.disabled,
                isPassword: isPassword,
                isObscured: _isObscured,
                showSuccess: showSuccess,
                color: mainColor,
                onToggleVisibility: () {
                  setState(() {
                    _isObscured = !_isObscured;
                  });
                },
              ),
              suffixIconConstraints: const BoxConstraints(
                minHeight: 20,
                minWidth: 20,
              ),
            ),
          ),
          if (_errorText != null && !widget.disabled)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                _errorText!,
                style: AppTextStyles.body4.copyWith(
                  color: AppColors.error,
                  height: 1.0,
                ),
              ),
            ),
        ],
      ),
    );
  }

  TextInputType _getKeyboardType() {
    switch (widget.type) {
      case AppInputType.email:
        return TextInputType.emailAddress;
      case AppInputType.password:
      case AppInputType.passwordConfirm:
        return TextInputType.visiblePassword;
      case AppInputType.name:
        return TextInputType.name;
    }
  }

  String _getDefaultHint() {
    switch (widget.type) {
      case AppInputType.email:
        return 'Enter your e-mail';
      case AppInputType.password:
        return 'Enter your password';
      case AppInputType.name:
        return 'Enter your name';
      case AppInputType.passwordConfirm:
        return 'Enter your password again';
    }
  }

  String _getDefaultLabel() {
    switch (widget.type) {
      case AppInputType.email:
        return 'E-mail';
      case AppInputType.password:
        return 'Password';
      case AppInputType.name:
        return 'Name';
      case AppInputType.passwordConfirm:
        return 'Password again';
    }
  }
}
