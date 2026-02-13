import 'package:flutter/material.dart';

class Room {
  final String name;
  final double setTemp;
  final double insideNow;
  final bool isOff;
  final Color cardColor;

  const Room({
    required this.name,
    required this.setTemp,
    required this.insideNow,
    required this.cardColor,
    this.isOff = false,
  });
}
