// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/features/auth/presentation/widget/app_auth_footer.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_email_field.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_forgot_password_button.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_password_field.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_primary_button.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_text_heading.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_text_label.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_text_password_label.dart';
import 'package:explore_egypt/features/auth/presentation/widget/app_text_subtitle.dart';
import 'package:explore_egypt/features/auth/presentation/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ExploreEgyptAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(56.h),
                const AppTextHeading(),
                Gap(8.h),
                const AppTextSubtitle(),
                Gap(32.h),
                // Email Field
                const AppTextLabel(),
                Gap(8.h),
                AppEmailField(),
                Gap(20.h),
                // Password Field
                const AppTextPasswordLabel(),
                Gap(8.h),
                AppPasswordField(),
                Gap(12.h),
                // Forgot Password
                AppForgotPasswordButton(),
                Gap(28.h),
                // Gold Gradient Login Button
                AppPrimaryButton(),
                Gap(100.h),
                // Create Account Link
                const AppAuthFooter(),
                Gap(24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
