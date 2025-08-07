import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

class PasswordInput extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const PasswordInput({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
  });

  @override
  State<PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  final FocusNode _focusNode = FocusNode();
  bool _isObscure = true;
  String? _errorText;

  void _toggleVisibility() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        setState(() {
          _errorText = widget.validator?.call(widget.controller?.text);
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
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
                color: _errorText != null ? Colors.red : Colors.black,
                width: 1.0),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/password_icon.svg',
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
                  validator : widget.validator,
                  controller: widget.controller,
                  obscureText: _isObscure,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: TextStyle(color: AppColor.grey),
                    border: InputBorder.none,
                    errorText: _errorText,
                    errorStyle: const TextStyle(fontSize: 11,color: Colors.red),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  _isObscure ? Icons.visibility_off : Icons.visibility,
                  color: Colors.black,
                ),
                onPressed: _toggleVisibility,
              ),
            ],
          ),
        ),
        // if (_errorText != null)
        //   Padding(
        //     padding: const EdgeInsets.only(left: 12.0, top: 4.0),
        //     child: Text(
        //       _errorText!,
        //       style: const TextStyle(color: Colors.red, fontSize: 12),
        //     ),
        //   ),
      ],
    );
  }
}
