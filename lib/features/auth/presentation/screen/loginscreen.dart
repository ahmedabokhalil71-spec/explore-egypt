// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ExploreEgyptAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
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
                const AppTextLabel(),
                Gap(8.h),
                const AppEmailField(),
                Gap(20.h),
                const AppTextPasswordLabel(),
                Gap(8.h),
                const AppPasswordField(),
                Gap(12.h),
                const AppForgotPasswordButton(),
                Gap(28.h),
                const AppPrimaryButton(),
                Gap(100.h),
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
