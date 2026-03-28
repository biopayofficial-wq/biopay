import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';

/// Country-code + phone number input field.
/// Uses a dropdown for country code and a text field for the number.
class PhoneInput extends StatelessWidget {
  const PhoneInput({
    super.key,
    required this.controller,
    this.validator,
    this.countryCode = '+91',
    this.onChanged,
  });

  final TextEditingController      controller;
  final String?    Function(String?)? validator;
  final String                     countryCode;
  final ValueChanged<String>?      onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Phone Number',
          style: AppTypography.titleSmall.copyWith(
            color:      AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller:     controller,
          validator:      validator,
          keyboardType:   TextInputType.phone,
          textInputAction: TextInputAction.done,
          onChanged:      onChanged,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          style: AppTypography.bodyLarge,
          decoration: InputDecoration(
            hintText:  'Enter 10-digit number',
            hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
            prefixIcon: Container(
              margin:  const EdgeInsets.only(right: 0),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child:   Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(countryCode,
                    style: AppTypography.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      color:      AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(width: 1, height: 20, color: AppColors.inputBorder),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
