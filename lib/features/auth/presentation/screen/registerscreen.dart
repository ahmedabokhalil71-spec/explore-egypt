// ignore_for_file: deprecated_member_use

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

class RegisterScope extends InheritedWidget {
  const RegisterScope({
    super.key,
    required this.passwordController,
    required super.child,
  });

  final TextEditingController passwordController;

  static RegisterScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<RegisterScope>();
  }

  @override
  bool updateShouldNotify(RegisterScope oldWidget) {
    return passwordController != oldWidget.passwordController;
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return RegisterScope(
      passwordController: _passwordController,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 24.w,
              vertical: 16.h,
            ),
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
                  Gap(24.h),
                  const AppFullNameLabel(),
                  const AppFullNameField(),
                  Gap(16.h),
                  const AppRegisterEmailLabel(),
                  const AppRegisterEmailField(),
                  Gap(16.h),
                  const AppRegisterPasswordFieldLabel(),
                  const AppRegisterPasswordField(),
                  Gap(16.h),
                  const AppConfirmPasswordFieldLabel(),
                  const AppConfirmPasswordField(),
                  Gap(18.h),
                  const AppRegisterTermsCheckbox(),
                  Gap(24.h),
                  const AppRegisterPrimaryButton(),
                  Gap(28.h),
                  const AppRegisterAuthFooter(),
                  Gap(12.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
