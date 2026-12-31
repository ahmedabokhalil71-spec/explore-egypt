// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/register/presentation/register_cubit/register_cubit.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppConfirmPasswordField extends StatefulWidget {
  const AppConfirmPasswordField({super.key});

  @override
  State<AppConfirmPasswordField> createState() =>
      _AppConfirmPasswordFieldState();
}

class _AppConfirmPasswordFieldState extends State<AppConfirmPasswordField> {
  bool _isConfirmPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final passwordController = context.read<RegisterCubit>().passwordController;

    return TextFormField(
      controller: context.read<RegisterCubit>().confirmPasswordController,
      obscureText: _isConfirmPasswordHidden,
      validator: (value) {
        if (value != passwordController.text) {
          return l10n.passwordMismatch;
        }
        if (value == null || value.isEmpty) {
          return l10n.confirmPasswordHint;
        }
        return null;
      },
      style: TextStyle(color: AppColors.textPrimary, fontSize: 14.sp),
      decoration: InputDecoration(
        hintText: l10n.confirmPasswordHint,
        hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 14.sp),
        prefixIcon: Icon(
          Icons.lock_outline,
          color: AppColors.textSecondary,
          size: 20.sp,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _isConfirmPasswordHidden
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: AppColors.textSecondary,
            size: 20.sp,
          ),
          onPressed: () {
            setState(() {
              _isConfirmPasswordHidden = !_isConfirmPasswordHidden;
            });
          },
        ),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: const BorderSide(color: AppColors.error),
        ),
      ),
    );
  }
}
