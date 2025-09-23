import 'package:flutter/material.dart';

class AddressData {
  final String type;
  final IconData icon;
  final String address;
  final String city;
  final String phone;

  AddressData({
    required this.type,
    required this.icon,
    required this.address,
    required this.city,
    required this.phone,
  });
}