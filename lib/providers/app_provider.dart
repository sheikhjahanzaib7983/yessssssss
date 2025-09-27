import 'package:flutter/foundation.dart';
import 'package:country_picker/country_picker.dart';
import '../services/phone_number_generator.dart';

class AppProvider with ChangeNotifier {
  final PhoneNumberGenerator _generator = PhoneNumberGenerator();

  late Country _selectedCountry;
  final ValueNotifier<List<String>> _generatedNumbers = ValueNotifier([]);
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
  ValueNotifier<List<String>> get generatedNumbers => _generatedNumbers;
  bool get isLoading => _isLoading;
  int get totalGenerated => _totalGenerated;
  int get validCount => _validCount;
  int get countriesUsedCount => _countriesUsed.length;
  double get successRate =>
      _totalGenerated > 0 ? (_validCount / _totalGenerated) * 100 : 0;

  // Setters
  void setCountry(Country country) {
    _selectedCountry = country;
    _generatedNumbers.value = []; // Clear numbers when country changes
    notifyListeners();
  }

  Future<void> generateNumbers(int count, bool noDuplicates) async {
    _isLoading = true;
    notifyListeners();

    final result = await _generator.generateBulkPhoneNumbers(
      country: _selectedCountry,
      count: count,
      noDuplicates: noDuplicates,
    );

    final numbers = result['numbers'] as List<String>;
    final validCount = result['validCount'] as int;

    _generatedNumbers.value = numbers;

    // Update stats
    _totalGenerated += numbers.length;
    _countriesUsed.add(_selectedCountry.countryCode);
    _validCount = validCount;

    _isLoading = false;
    notifyListeners();
  }

  void clearResults() {
    _generatedNumbers.value = [];
    notifyListeners();
  }
}
