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
  bool _isObscure = true;

  void _toggleVisibility() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12.0),
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 1.0),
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
              controller: widget.controller,
              obscureText: _isObscure,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: TextStyle(color: AppColor.grey),
                border: InputBorder.none,
              ),
              validator: widget.validator,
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
    );
  }
}