import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'app_colors.dart';
import 'app_sizes.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final Color? fillColor;
  final String? hintText;
  final double? textSize, cursorHeight;
  final int? maxLines;
  final String? prefixIcon;
  final Widget? suffixIcon;
  final bool? isNumberTypeField, isReadOnly;
  final TextInputType? keyboardType;
  final Key? fromKey;
  final FocusNode? focusNode;
  final Function(String)? onSubmit;
  final Function(String)? onChanged;

  final String? Function(String?)? validator;
  final bool? isBorder, isFilled;
  final Color? borderColor;
  final int? maxInputLength; // New parameter

  const AppTextField({
    super.key,
    required this.controller,
    this.fillColor,
    this.validator,
    this.fromKey,
    this.focusNode,
    this.onSubmit,
    this.maxLines = 1,
    this.prefixIcon,
    this.suffixIcon,
    this.isNumberTypeField,
    this.keyboardType,
    this.isReadOnly,
    this.hintText,
    this.isBorder,
    this.borderColor,
    this.isFilled,
    this.textSize,
    this.cursorHeight,
    this.maxInputLength,
    this.onChanged, // Initialize the new parameter
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final underlineBorder = UnderlineInputBorder(
      borderSide: BorderSide(
        width: width * 0.0035,
        color: AppColor.black.withOpacity(0.8),
      ),
    );

    final outlineBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: borderColor ?? AppColor.black.withOpacity(0.6),
      ),
    );

    final underLineFocusBorder = UnderlineInputBorder(
      borderSide: BorderSide(
        color: Colors.yellow,
        width: width * 0.004,
      ),
    );
    final underLineErrorBorder = UnderlineInputBorder(
      borderSide: BorderSide(
        color: AppColor.red,
        width: width * 0.004,
      ),
    );

    final outlineFocusBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.blue),
    );

    final outlineErrorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(
        color: AppColor.red,
      ),
    );

    return Column(
      children: [
        Visibility(
          visible: maxLines != 1 ? false : true,
          child: SizedBox(height: height * 0.004),
        ),
        Semantics(
          label: hintText,
          child: TextFormField(
            readOnly: isReadOnly ?? false,
            key: fromKey,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            controller: controller,
            cursorColor: Colors.black,
            cursorHeight: cursorHeight ?? height * 0.028,
            maxLines: maxLines ?? 1,
            inputFormatters: [
              if (isNumberTypeField ?? false)
                FilteringTextInputFormatter.digitsOnly,
              if (maxInputLength != null)
                LengthLimitingTextInputFormatter(maxInputLength),
            ],
            keyboardType: isNumberTypeField ?? false
                ? TextInputType.number
                : keyboardType ?? TextInputType.text,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: Colors.black,
              fontSize: textSize ?? width * 0.035,
              fontWeight: FontWeight.w500,
            ),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: isBorder ?? false ? width * 0.04 : width * 0.01,
                vertical: height * 0.014,
              ),
              counterStyle: const TextStyle(height: double.minPositive),
              counterText: "",
              alignLabelWithHint: true,
              focusColor: Colors.black,
              hintText: hintText ?? "",
              hintStyle: TextStyle(
                fontSize: AppSizer.fontSize13,
                color: AppColor.black.withOpacity(0.6),
                fontWeight: FontWeight.w500,
              ),
              fillColor: fillColor ?? AppColor.white,
              filled: isFilled ?? true,
              border: isBorder ?? false ? outlineBorder : underlineBorder,
              enabledBorder:
              isBorder ?? false ? outlineBorder : underlineBorder,
              focusedBorder:
              isBorder ?? false ? outlineFocusBorder : underLineFocusBorder,
              errorBorder:
              isBorder ?? false ? outlineErrorBorder : underLineErrorBorder,
              prefixIcon: prefixIcon == null
                  ? null
                  : Padding(
                padding: EdgeInsets.only(right: width * 0.02),
                child: SvgPicture.asset(prefixIcon!),
              ),
              prefixIconConstraints: BoxConstraints(
                minHeight: height * 0.05,
                minWidth: width * 0.05,
              ),
              suffixIcon: suffixIcon,
            ),
            validator: validator,
            focusNode: focusNode,
            onFieldSubmitted: onSubmit,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}