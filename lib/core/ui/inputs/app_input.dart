import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/utils/responsive.dart';

enum AppInputType { email, password, name }

class AppInput extends StatefulWidget {
  final AppInputType type;
  final TextEditingController? controller;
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
  bool _isObscured = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();

    _isObscured = false;

    _controller.addListener(_validate);
    _focusNode.addListener(_onFocusChange);
  }

  void _validate() {
    if (widget.disabled) return;

    final value = _controller.text;
    String? error;

    switch (widget.type) {
      case AppInputType.email:
        if (widget.required && value.isEmpty) {
          error = 'Enter your e-mail';
        } else if (value.isNotEmpty) {
          final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
          if (!emailRegex.hasMatch(value)) error = 'Enter correct e-mail';
        }
        break;
      case AppInputType.password:
        if (widget.required && value.isEmpty) {
          error = 'Enter your password';
        } else if (value.isNotEmpty && value.length < 6) {
          error = 'Password field must be at leat 5 characters';
        }
        break;
      case AppInputType.name:
        if (widget.required && value.isEmpty) {
          error = 'Enter your name';
        }
        break;
    }

    final bool isValid = error == null &&
        (widget.required ? value.isNotEmpty : true);

    if (_errorText != error || _isValid != isValid) {
      if (mounted) {
        setState(() {
          _errorText = error;
          _isValid = isValid;
        });
      }
      widget.onValidated?.call(isValid);
    }
    widget.onChanged?.call(value);
  }

  void _onFocusChange() {
    if (widget.autoValidate && !_focusNode.hasFocus &&
        _controller.text.isNotEmpty) {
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
    final bool isPassword = widget.type == AppInputType.password;

    final Color mainColor = widget.disabled
        ? AppColors.gray500
        : (_errorText != null ? AppColors.error : (_isValid
        ? AppColors.success
        : AppColors.gray800));

    final Color hintColor = widget.disabled ? AppColors.gray500 : AppColors
        .gray600;

    return SizedBox(
      width: 327.0.w,
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        enabled: !widget.disabled,
        obscureText: isPassword ? _isObscured : false,
        obscuringCharacter: '*',
        cursorColor: AppColors.error,
        keyboardType: _getKeyboardType(),
        style: AppTextStyles.body2.copyWith(color: mainColor),
        decoration: InputDecoration(
          hintText: widget.hintText ?? _getDefaultHint(),
          labelText: widget.labelText ?? _getDefaultLabel(),
          errorText: widget.disabled ? null : _errorText,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle: AppTextStyles.headline4.copyWith(
              color: AppColors.gray800),
          hintStyle: AppTextStyles.body2.copyWith(color: hintColor),
          errorStyle: AppTextStyles.body4.copyWith(color: AppColors.error),
          disabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.gray500)),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: _isValid ? AppColors.success : AppColors.gray600),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: _isValid ? AppColors.success : AppColors.gray800),
          ),
          suffixIcon: _buildSuffixIcon(mainColor),
          suffixIconConstraints: BoxConstraints(
              minHeight: 20.h, minWidth: 20.w),
        ),
        onChanged: (_) => _validate(),
      ),
    );
  }

  Widget? _buildSuffixIcon(Color color) {
    if (widget.disabled) return null;

    if (_isValid) {
      return Padding(
        padding: EdgeInsets.only(top: 20.h),
        child: SvgPicture.asset(
            'assets/icons/Check.svg', width: 20.w, height: 20.h),
      );
    }

    if (widget.type == AppInputType.password) {
      return GestureDetector(
        onTap: () => setState(() => _isObscured = !_isObscured),
        child: Padding(
          padding: EdgeInsets.only(top: 20.h),
          child: SvgPicture.asset(
            _isObscured
                ? 'assets/icons/eye closed.svg'
                : 'assets/icons/eye open.svg',
            width: 20.w,
            height: 20.h,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
        ),
      );
    }
    return null;
  }

  TextInputType _getKeyboardType() {
    switch (widget.type) {
      case AppInputType.email:
        return TextInputType.emailAddress;
      case AppInputType.password:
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
    }
  }
}