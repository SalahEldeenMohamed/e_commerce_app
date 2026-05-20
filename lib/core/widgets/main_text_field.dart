import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manager.dart';
import '../resources/font_manager.dart';
import '../resources/styles_manager.dart';
import '../resources/values_manager.dart';

class BuildTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final bool isObscured;
  final String? label;
  final String? hint;
  final TextInputType textInputType;
  final IconData? iconData;
  final Color? backgroundColor;
  final Color? borderBackgroundColor;
  final TextStyle? hintTextStyle;
  final TextStyle? labelTextStyle;
  final Color? cursorColor;
  final bool readonly;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validation;
  final void Function()? onTap;
  final void Function(String)? onChanged;

  const BuildTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.nextFocus,
    this.label,
    this.hint,
    this.isObscured = false,
    this.iconData,
    this.textInputType = TextInputType.text,
    this.backgroundColor,
    this.hintTextStyle,
    this.labelTextStyle,
    this.cursorColor,
    this.readonly = false,
    this.validation,
    this.onTap,
    this.maxLines,
    this.prefixIcon,
    this.borderBackgroundColor,
    this.suffixIcon,
    this.onChanged,
  });

  @override
  State<BuildTextField> createState() => _BuildTextFieldState();
}

class _BuildTextFieldState extends State<BuildTextField> {
  late bool hidden;

  @override
  void initState() {
    super.initState();
    hidden = widget.isObscured;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.label != null
            ? Padding(
          padding: const EdgeInsets.only(top: AppPadding.p2),
          child: Text(
            widget.label!,
            style: widget.labelTextStyle ??
                getMediumStyle(color: Colors.white)
                    .copyWith(fontSize: FontSize.s18.sp),
          ),
        )
            : const SizedBox(),

        Container(
          margin: const EdgeInsets.only(top: AppMargin.m5),
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? ColorManager.darkGrey,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color:
              widget.borderBackgroundColor ?? ColorManager.primary,
            ),
          ),
          clipBehavior: Clip.antiAliasWithSaveLayer,

          child: TextFormField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            readOnly: widget.readonly,
            maxLines: widget.isObscured ? 1 : (widget.maxLines ?? 1),
            obscureText: hidden,
            obscuringCharacter: '*',
            keyboardType: widget.textInputType,
            cursorColor: widget.cursorColor ?? ColorManager.black,

            style: getMediumStyle(
              color: ColorManager.black,
            ).copyWith(
              fontSize: FontSize.s18.sp,
            ),

            decoration: InputDecoration(
              hintText: widget.hint,

              hintStyle: widget.hintTextStyle ??
                  getMediumStyle(
                    color: ColorManager.grey,
                  ).copyWith(
                    fontSize: FontSize.s16.sp,
                  ),

              border: InputBorder.none,

              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
              ),

              prefixIcon: widget.prefixIcon,

              suffixIcon: widget.isObscured
                  ? IconButton(
                onPressed: () {
                  setState(() {
                    hidden = !hidden;
                  });
                },
                icon: Icon(
                  hidden
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: ColorManager.grey,
                ),
              )
                  : widget.suffixIcon,
            ),

            validator: widget.validation,

            onTap: widget.onTap,

            onChanged: widget.onChanged,

            textInputAction: widget.nextFocus != null
                ? TextInputAction.next
                : TextInputAction.done,

            onEditingComplete: () {
              widget.focusNode?.unfocus();

              if (widget.nextFocus != null) {
                FocusScope.of(context)
                    .requestFocus(widget.nextFocus);
              }
            },
          ),
        ),
      ],
    );
  }
}