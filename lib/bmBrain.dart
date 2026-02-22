import 'dart:math';

import 'package:flutter/material.dart';

class BMIBrain {
  BMIBrain({required this.weight, required this.height});
  final int weight;
  final int height;

  double? _bmi;

  String CalcuelateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi!.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi! >= 25) {
      return 'Overweight';
    } else if (_bmi! >= 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  String getInterpreter() {
    if (_bmi! >= 25) {
      return 'Risiko sedang terkena penyakit jantung, tekanan darah tinggi, stroke, diabetes melitus.';
    } else if (_bmi! >= 18.5) {
      return 'Risiko rendah (kisaran sehat';
    } else {
      return 'Kemungkinan kekurangan nutrisi dan osteoporosis.';
    }
  }
}
