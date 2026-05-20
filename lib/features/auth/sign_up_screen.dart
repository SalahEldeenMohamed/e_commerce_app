import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/resources/assets_manager.dart';
import '../../core/resources/color_manager.dart';
import '../../core/resources/font_manager.dart';
import '../../core/resources/styles_manager.dart';
import '../../core/resources/values_manager.dart';
import '../../core/routes_manager/routes.dart';
import '../../core/widgets/custom_elevated_button.dart';
import '../../core/widgets/main_text_field.dart';
import '../../core/widgets/validators.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.p12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppSize.s60.h),
                Center(child: Image.asset(ImageAssets.appLogo)),
                SizedBox(height: AppSize.s40.h),
                BuildTextField(
                  backgroundColor: Colors.white,
                  hint: 'Enter your full name',
                  label: 'Full Name',
                  textInputType: TextInputType.name,
                  validation: AppValidators.validateFullName,
                ),
                SizedBox(height: AppSize.s18.h),
                BuildTextField(
                  backgroundColor: Colors.white,
                  hint: 'Enter your mobile no.',
                  label: 'Mobile Number',
                  textInputType: TextInputType.phone,
                  validation: AppValidators.validatePhoneNumber,
                ),
                SizedBox(height: AppSize.s18.h),
                BuildTextField(
                  backgroundColor: Colors.white,
                  hint: 'Enter your email address',
                  label: 'E-mail Address',
                  textInputType: TextInputType.emailAddress,
                  validation: AppValidators.validateEmail,
                ),
                SizedBox(height: AppSize.s18.h),
                BuildTextField(
                  backgroundColor: Colors.white,
                  hint: 'Enter your password',
                  label: 'Password',
                  textInputType: TextInputType.visiblePassword,
                  validation: AppValidators.validatePassword,
                  isObscured: true,
                ),
                SizedBox(height: AppSize.s40.h),
                Center(
                  child: SizedBox(
                    child: CustomElevatedButton(
                      isStaiumBorder: false,
                      label: 'Sign Up',
                      backgroundColor: Colors.white,
                      textStyle: getBoldStyle(
                        color: ColorManager.primary,
                      ).copyWith(fontSize: FontSize.s28),
                      onTap: () {
                        Navigator.of(context).pushNamed(Routes.signInRoute);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
