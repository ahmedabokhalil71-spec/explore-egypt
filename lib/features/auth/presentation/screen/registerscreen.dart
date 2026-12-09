import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_auth_top_bar.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_confirm_password_field.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_confirm_password_field_label.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_field_label.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_full_name_field.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_auth_footer.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_email_field.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_email_label.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_password_field.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_password_field_label.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_primary_button.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_subtitle.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_register_terms_checkbox.dart';
import 'package:explore_egypt/features/auth/presentation/widget/appregisterheading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppAuthTopBar(),
                Gap(28.h),
                const AppRegisterHeading(),
                Gap(10.h),
                const AppRegisterSubtitle(),
                // Full Name
                AppFullNameLabel(),
                AppFullNameField(),
                Gap(16.h),
                // Email
                AppRegisterEmailLabel(),
                AppRegisterEmailField(),
                Gap(16.h),
                // Password
                AppRegisterPasswordFieldLabel(),
                AppRegisterPasswordField(),
                Gap(16.h),
                // Confirm Password
                AppConfirmPasswordFieldLabel(),
                AppConfirmPasswordField(),
                Gap(18.h),
                // Terms & Conditions
                AppRegisterTermsCheckbox(),
                Gap(24.h),
                // Create Account Button
                AppRegisterPrimaryButton(),
                Gap(28.h),
                // Already have an account? Login
                AppRegisterAuthFooter(),
                Gap(12.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
