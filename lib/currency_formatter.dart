import 'package:flutter/material.dart';

extension MoneyFormatter on Animation<double> {
  String toMoneyString() {
    String digits = value.toInt().toString();

    String result = "";
    int count = 0;

    for (int i = digits.length - 1; i >= 0; i--) {
      if (count == 3) {
        result = ',$result';
        count = 0;
      }
      result = digits[i] + result;
      count++;
    }

    return '\$$result';
  }
}
