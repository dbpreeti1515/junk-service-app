import 'package:flutter/material.dart';

class ChatText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;

  const ChatText({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final defaultFontSize = width / 28;

    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: fontSize ?? defaultFontSize,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color ?? Colors.black,
        height: height ?? 1.5,
        decoration: textDecoration ?? TextDecoration.none,
      ),
      textAlign: textAlign,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
