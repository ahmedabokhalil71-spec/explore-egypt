// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/register/presentation/widget/app_auth_top_bar.dart';
import 'package:explore_egypt/features/auth/forgot_password/presentation/widget/forgot_password_email_field.dart';
import 'package:explore_egypt/features/auth/forgot_password/presentation/widget/forgot_password_header.dart';
import 'package:explore_egypt/features/auth/forgot_password/presentation/widget/forgot_password_submit_button.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ForgotPasswordScope extends InheritedWidget {
  const ForgotPasswordScope({
    super.key,
    required this.emailController,
    required this.onSubmit,
    required super.child,
  });

  final TextEditingController emailController;
  final VoidCallback onSubmit;

  static ForgotPasswordScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<ForgotPasswordScope>();
    assert(scope != null, 'No ForgotPasswordScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(ForgotPasswordScope oldWidget) {
    return emailController != oldWidget.emailController ||
        onSubmit != oldWidget.onSubmit;
  }
}

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onResetPassword() {
    final l10n = AppLocalizations.of(context)!;

    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.resetPasswordSuccess(email)),
        backgroundColor: AppColors.surface,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return ForgotPasswordScope(
      emailController: _emailController,
      onSubmit: _onResetPassword,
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
                children: [
                  const AppAuthTopBar(),
                  Gap(52.h),
                  const ForgotPasswordHeader(),
                  Gap(32.h),
                  const ForgotPasswordEmailField(),
                  Gap(20.h),
                  const ForgotPasswordSubmitButton(),
                  Gap(16.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
