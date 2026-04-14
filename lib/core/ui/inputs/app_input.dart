import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/utils/responsive.dart';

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

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();

    _isObscured = true;

    _controller.addListener(_validate);
    _focusNode.addListener(_onFocusChange);
    widget.compareController?.addListener(_validate);
    
    WidgetsBinding.instance.addPostFrameCallback((_) => _validate());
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
          error = 'Password must be at least 6 characters';
        }
        break;
      case AppInputType.passwordConfirm:
        if (widget.required && value.isEmpty) {
          error = 'Confirm your password';
        } else if (value.isNotEmpty &&
            widget.compareController != null &&
            value != widget.compareController!.text) {
          error = 'Passwords do not match';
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
    widget.compareController?.removeListener(_validate);
    if (widget.controller == null) _controller.dispose();
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isPassword = widget.type == AppInputType.password ||
        widget.type == AppInputType.passwordConfirm;

    final bool showSuccess = _isValid && 
        (widget.type == AppInputType.email || widget.type == AppInputType.passwordConfirm);

    final Color mainColor = widget.disabled
        ? AppColors.gray500
        : (_errorText != null ? AppColors.error : (showSuccess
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
          labelText: widget.labelText ?? _getDefaultLabel(),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle: AppTextStyles.headline4.copyWith(color: AppColors.gray700, fontSize: 21),
          floatingLabelStyle: AppTextStyles.headline4.copyWith(
            color: AppColors.gray700,
            fontSize: 18.sp,
          ),
          hintText: widget.hintText ?? _getDefaultHint(),
          errorText: widget.disabled ? null : _errorText,
          contentPadding: EdgeInsets.only(top: 24.h, bottom: 8.h),
          hintStyle: AppTextStyles.body2.copyWith(color: hintColor),
          errorStyle: AppTextStyles.body4.copyWith(color: AppColors.error),
          disabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.gray500)),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: showSuccess ? AppColors.success : AppColors.gray600),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: showSuccess ? AppColors.success : AppColors.gray800),
          ),
          suffixIcon: _buildSuffixIcon(mainColor, showSuccess),
          suffixIconConstraints: BoxConstraints(
              minHeight: 20.h, minWidth: 20.w),
        ),
        onChanged: (_) => _validate(),
      ),
    );
  }

  Widget? _buildSuffixIcon(Color color, bool showSuccess) {
    if (widget.disabled) return null;

    final List<Widget> icons = [];

    if (widget.type == AppInputType.password || widget.type == AppInputType.passwordConfirm) {
      icons.add(
        GestureDetector(
          onTap: () => setState(() => _isObscured = !_isObscured),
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

    if (showSuccess) {
      if (icons.isNotEmpty) icons.add(SizedBox(width: 8.w));
      icons.add(
        SvgPicture.asset(
          'assets/icons/Check.svg', 
          width: 20.w, 
          height: 20.h
        ),
      );
    }

    if (icons.isEmpty) return null;

    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: icons,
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