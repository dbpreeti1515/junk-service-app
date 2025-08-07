import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

class CustomTextInput extends StatefulWidget {
  final String hintText;
  final String svgPath;
  final TextEditingController? controller;
  final bool isEmail;
  final bool isNumeric;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextInput({
    super.key,
    required this.hintText,
    required this.svgPath,
    this.controller,
    this.isEmail = false,
    this.isNumeric = false,
    this.validator,
    this.inputFormatters,
  });

  @override
  State<CustomTextInput> createState() => _CustomTextInputState();
}

class _CustomTextInputState extends State<CustomTextInput> {
  final FocusNode _focusNode = FocusNode();
  String? errorText;

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        setState(() {
          errorText = widget.validator?.call(widget.controller?.text);
        });
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 12.0),
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
                color: errorText != null ? Colors.red : Colors.black, width: 1.0),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                widget.svgPath,
                width: 24.0,
                height: 24.0,
              ),
              const SizedBox(width: 8.0),
              Container(
                width: 1.0,
                height: 28.0,
                color: Colors.black,
              ),
              const SizedBox(width: 8.0),
              Expanded(
                child: TextFormField(
                  focusNode: _focusNode,
                  controller: widget.controller,
                  validator : widget.validator,
                  inputFormatters: widget.inputFormatters,
                  textCapitalization: widget.isEmail ? TextCapitalization.none : TextCapitalization.words,
                  keyboardType: widget.isNumeric
                      ? TextInputType.number
                      : widget.isEmail
                      ? TextInputType.emailAddress
                      : TextInputType.text,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: TextStyle(color: AppColor.grey),
                    border: InputBorder.none,
                    errorText: errorText,
                    errorStyle: const TextStyle(fontSize: 11,color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
        // if (errorText != null)
        //   Padding(
        //     padding: const EdgeInsets.only(top: 4.0, left: 12.0),
        //     child: Text(
        //       errorText!,
        //       style: TextStyle(color: Colors.red, fontSize: 12),
        //     ),
        //   ),
      ],
    );
  }
}
