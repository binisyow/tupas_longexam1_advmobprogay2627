import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

enum CustomButtonType { filled, outlined, text }

class CustomButton extends StatelessWidget {
  final CustomButtonType buttonType;
  final String buttonName;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    this.buttonType = CustomButtonType.filled,
    required this.buttonName,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );

    switch (buttonType) {
      case CustomButtonType.filled:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: FB_DARK_PRIMARY,
            elevation: 0,
            padding: padding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            buttonName,
            style: TextStyle(
              fontSize: ScreenUtil().setSp(12),
              color: FB_TEXT_COLOR_WHITE,
              fontWeight: FontWeight.w500,
            ),
          ),
        );

      case CustomButtonType.outlined:
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            side: const BorderSide(color: Color(0xFFC0C0C0)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            buttonName,
            style: TextStyle(
              fontSize: ScreenUtil().setSp(12),
              color: FB_TEXT_COLOR_WHITE,
              fontWeight: FontWeight.w500,
            ),
          ),
        );

      case CustomButtonType.text:
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(padding: padding),
          child: Text(
            buttonName,
            style: TextStyle(
              fontSize: ScreenUtil().setSp(12),
              color: FB_TEXT_COLOR_WHITE,
            ),
          ),
        );
    }
  }
}
