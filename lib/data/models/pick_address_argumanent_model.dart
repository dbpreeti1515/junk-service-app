import 'package:flutter/material.dart';

class PickAddressArgumentModel {
  final VoidCallback onTap;
  final String? selectedAddress;

  PickAddressArgumentModel({
    required this.onTap,
    this.selectedAddress,
  });
}