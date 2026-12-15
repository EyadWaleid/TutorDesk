import 'package:flutter/material.dart';
class ToggleOption<T> {
  const ToggleOption(this.value, {this.iconData});

  final T value;
  final IconData? iconData;
}