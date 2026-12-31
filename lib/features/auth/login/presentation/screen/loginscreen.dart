// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/services/service_locator.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/login/presentation/login_cubit/login_cubit.dart';
import 'package:explore_egypt/features/auth/login/presentation/login_cubit/login_state.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_auth_footer.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_email_field.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_forgot_password_button.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_password_field.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_primary_button.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_text_heading.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_text_label.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_text_password_label.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/app_text_subtitle.dart';
import 'package:explore_egypt/features/auth/login/presentation/widget/custom_app_bar.dart';
import 'package:explore_egypt/features/home/presentation/screen/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final formKey = GlobalKey<FormState>();

    return BlocProvider<LoginCubit>(
      create: (_) => sl<LoginCubit>(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
              (_) => false,
            );
          } else if (state is LoginFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: const ExploreEgyptAppBar(),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
                child: Form(
                  key: formKey,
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
        },
      ),
    );
  }
}
