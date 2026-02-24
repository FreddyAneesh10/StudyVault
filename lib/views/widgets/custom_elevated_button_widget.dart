import 'package:flutter/material.dart';
import 'package:study_vault/core/constants/app_colors.dart';
import '../../core/utils/screen_utils.dart' as ScreenUtils;

class CustomElevatedButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final double? width;
  final double? height;
  final double? fontSize;
  final Color? backGroundColor;

  const CustomElevatedButtonWidget({
    super.key,
    this.onPressed,
    required this.text,
    this.width,
    this.height,
    this.fontSize,
    this.backGroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 50,
      width: width ?? ScreenUtils.screenWidth(context, dividedBy: 1.08),
      child: ElevatedButton(
        onPressed: onPressed,
        // style: ElevatedButton.styleFrom(
        //   backgroundColor: backGroundColor ?? AppColors.yellow,
        // ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ),
      ),
    );
  }
}
