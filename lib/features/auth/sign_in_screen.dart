import 'package:e_commerce_app/core/resources/color_manager.dart';
import 'package:e_commerce_app/core/resources/font_manager.dart';
import 'package:e_commerce_app/core/resources/styles_manager.dart';
import 'package:e_commerce_app/core/resources/values_manager.dart';
import 'package:e_commerce_app/core/routes_manager/routes.dart';
import 'package:e_commerce_app/core/widgets/custom_elevated_button.dart';
import 'package:e_commerce_app/core/widgets/main_text_field.dart';
import 'package:e_commerce_app/core/widgets/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/resources/assets_manager.dart';
import '../../core/resources/constants_manager.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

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
                Text(
                  AppConstants.signInTitle,
                  style: getBoldStyle(
                    color: Colors.white,
                  ).copyWith(fontSize: FontSize.s26),
                ),
                Text(
                  AppConstants.signInSubTitle,
                  style: getRegularStyle(
                    color: Colors.white,
                  ).copyWith(fontSize: FontSize.s20),
                ),
                SizedBox(height: AppSize.s40.h),
                BuildTextField(
                  backgroundColor: Colors.white,
                  hint: 'Enter your email',
                  label: 'Email',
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
                SizedBox(height: AppSize.s8.h),
                Row(
                  children: [
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        AppConstants.signInForgetPassword,
                        style: getMediumStyle(
                          color: Colors.white,
                        ).copyWith(fontSize: FontSize.s20),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSize.s50.h),
                Center(
                  child: SizedBox(
                    child: CustomElevatedButton(
                      isStaiumBorder: false,
                      label: 'Login',
                      backgroundColor: Colors.white,
                      textStyle: getBoldStyle(
                        color: ColorManager.primary,
                      ).copyWith(fontSize: FontSize.s28),
                      onTap: () {
                        Navigator.of(context).pushNamed(Routes.mainRoute);
                      },
                    ),
                  ),
                ),
                SizedBox(height: AppSize.s30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                        AppConstants.signInText1,
                      style: getSemiBoldStyle(color: Colors.white)
                      .copyWith(fontSize: FontSize.s22),
                    ),
                    SizedBox(width: AppSize.s8),
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pushNamed(Routes.signUpRoute);
                      },
                      child: Text(
                        AppConstants.signInText2,
                        style: getSemiBoldStyle(color: Colors.white)
                            .copyWith(fontSize: FontSize.s22),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}