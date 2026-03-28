import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

/// Styled text input field matching the BioPay design system.
/// Wraps [TextFormField] with consistent styling, label, and error handling.
///
/// Usage:
/// ```dart
/// TextInputField(
///   label:       'Phone Number',
///   hint:        'Enter your phone number',
///   controller:  _phoneCtrl,
///   keyboardType: TextInputType.phone,
///   validator:   Validators.phone,
/// )
/// ```
class TextInputField extends StatelessWidget {
  const TextInputField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obscureText  = false,
    this.maxLines     = 1,
    this.enabled      = true,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.onFieldSubmitted,
    this.inputFormatters,
    this.autofocus = false,
    this.focusNode,
  });

  final String                label;
  final String?               hint;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType?        keyboardType;
  final TextInputAction?      textInputAction;
  final bool                  obscureText;
  final int                   maxLines;
  final bool                  enabled;
  final Widget?               prefixIcon;
  final Widget?               suffixIcon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final List<TextInputFormatter>? inputFormatters;
  final bool                  autofocus;
  final FocusNode?            focusNode;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(label, style: AppTypography.titleSmall.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        )),
        const SizedBox(height: 8),

        // Input field
        TextFormField(
          controller:       controller,
          validator:        validator,
          keyboardType:     keyboardType,
          textInputAction:  textInputAction,
          obscureText:      obscureText,
          maxLines:         maxLines,
          enabled:          enabled,
          autofocus:        autofocus,
          focusNode:        focusNode,
          onChanged:        onChanged,
          onFieldSubmitted: onFieldSubmitted,
          inputFormatters:  inputFormatters,
          style:            AppTypography.bodyLarge,
          decoration: InputDecoration(
            hintText:   hint,
            hintStyle:  AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
            prefixIcon: prefixIcon != null
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child:   prefixIcon,
                  )
                : null,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}
