import 'dart:math';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/foundation.dart';

class PhoneNumberGenerator {
  final Random _random = Random();

  String _generateDigits(int length) =>
      List.generate(length, (_) => _random.nextInt(10)).join('');

  String generatePhoneNumber(Country country) {
    final numberPart = _generateDigits(9);
    return '+${country.phoneCode}$numberPart';
  }

  bool validatePhoneNumber(String number, Country country) {
    return number.startsWith('+${country.phoneCode}');
  }

  Future<Map<String, dynamic>> generateBulkPhoneNumbers({
    required Country country,
    required int count,
    required bool noDuplicates,
  }) async {
    return compute(_generateBulkNumbers, {
      'country': country,
      'count': count,
      'noDuplicates': noDuplicates,
    });
  }
}

Map<String, dynamic> _generateBulkNumbers(Map<String, dynamic> params) {
  final country = params['country'] as Country;
  final count = params['count'] as int;
  final noDuplicates = params['noDuplicates'] as bool;
  final random = Random();

  String generateDigits(int length) =>
      List.generate(length, (_) => random.nextInt(10)).join('');

  String generatePhoneNumber(Country c) {
    final numberPart = generateDigits(9);
    return '+${c.phoneCode}$numberPart';
  }

  bool validatePhoneNumber(String number, Country c) {
    return number.startsWith('+${c.phoneCode}');
  }

  final numbers = <String>[];
  final seen = <String>{};
  int attempts = 0;
  final maxAttempts = count * 20;

  while (numbers.length < count && attempts < maxAttempts) {
    final number = generatePhoneNumber(country);
    if (noDuplicates) {
      if (!seen.contains(number)) {
        seen.add(number);
        numbers.add(number);
      }
    } else {
      numbers.add(number);
    }
    attempts++;
  }

  final validCount = numbers
      .where((number) => validatePhoneNumber(number, country))
      .length;

  return {'numbers': numbers, 'validCount': validCount};
}
