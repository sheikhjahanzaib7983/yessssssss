import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import '../services/phone_number_generator.dart';

class AppProvider with ChangeNotifier {
  final PhoneNumberGenerator _generator = PhoneNumberGenerator();

  late Country _selectedCountry;
  List<String> _generatedNumbers = [];
  bool _isLoading = false;

  // Statistics
  int _totalGenerated = 0;
  int _validCount = 0;
  final Set<String> _countriesUsed = {};

  AppProvider() {
    _selectedCountry = Country.worldWide;
  }

  // Getters
  Country get selectedCountry => _selectedCountry;
  List<String> get generatedNumbers => _generatedNumbers;
  bool get isLoading => _isLoading;
  int get totalGenerated => _totalGenerated;
  int get validCount => _validCount;
  int get countriesUsedCount => _countriesUsed.length;
  double get successRate =>
      _totalGenerated > 0 ? (_validCount / _totalGenerated) * 100 : 0;

  // Setters
  void setCountry(Country country) {
    _selectedCountry = country;
    _generatedNumbers = []; // Clear numbers when country changes
    notifyListeners();
  }

  Future<void> generateNumbers(int count, bool noDuplicates) async {
    _isLoading = true;
    notifyListeners();

    final numbers = await _generator.generateBulkPhoneNumbers(
      country: _selectedCountry,
      count: count,
      noDuplicates: noDuplicates,
    );
    _generatedNumbers = numbers;

    // Update stats
    _totalGenerated += numbers.length;
    _countriesUsed.add(_selectedCountry.countryCode);
    _validCount = numbers
        .where(
          (number) =>
              _generator.validatePhoneNumber(number, _selectedCountry),
        )
        .length;

    _isLoading = false;
    notifyListeners();
  }

  void clearResults() {
    _generatedNumbers = [];
    notifyListeners();
  }
}
