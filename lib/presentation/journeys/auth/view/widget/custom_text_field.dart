import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/app_constants.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final bool isPassword;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool isPasswordVisible;
  final VoidCallback? onPasswordToggle;
  final String? errorText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final bool enabled;
  final int? maxLines;

  const CustomTextField({
    Key? key,
    required this.label,
    this.hint,
    this.isPassword = false,
    this.controller,
    this.onChanged,
    this.validator,
    this.isPasswordVisible = false,
    this.onPasswordToggle,
    this.errorText,
    this.keyboardType,
    this.inputFormatters,
    this.prefixIcon,
    this.enabled = true,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSizes.sm),
        Container(
          height: maxLines == 1 ? AppSizes.inputHeight : null,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            border: Border.all(
              color: errorText != null ? AppColors.error : AppColors.border,
              width: 1,
            ),
            color: enabled ? AppColors.surface : AppColors.background,
          ),
          child: TextFormField(
            controller: controller,
            onChanged: onChanged,
            validator: validator,
            obscureText: isPassword && !isPasswordVisible,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            enabled: enabled,
            maxLines: maxLines,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w400,
            ),
            decoration: InputDecoration(
              hintText: hint ?? 'Enter your $label',
              hintStyle: const TextStyle(
                fontSize: 16,
                color: AppColors.textTertiary,
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: prefixIcon,
              suffixIcon: isPassword
                  ? IconButton(
                      onPressed: onPasswordToggle,
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                        size: AppSizes.iconSize,
                      ),
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md,
                vertical: AppSizes.md,
              ),
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: AppSizes.xs),
          Text(
            errorText!,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.error,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ],
    );
  }
}
