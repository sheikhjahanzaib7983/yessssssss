import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  SharedPreferences? _prefs;

  bool _safeMode = true;
  int _defaultQuantity = 10;
  bool _exportNotification = true;
  String _defaultCountry = 'US';

  bool get safeMode => _safeMode;
  int get defaultQuantity => _defaultQuantity;
  bool get exportNotification => _exportNotification;
  String get defaultCountry => _defaultCountry;

  // Private constructor to prevent direct instantiation
  SettingsProvider._internal();

  // Public factory method for async initialization
  static Future<SettingsProvider> create() async {
    final provider = SettingsProvider._internal();
    await provider._loadPreferences();
    return provider;
  }

  Future<void> _loadPreferences() async {
    _prefs = await SharedPreferences.getInstance();
    _safeMode = _prefs?.getBool('safeMode') ?? true;
    _defaultQuantity = _prefs?.getInt('defaultQuantity') ?? 10;
    _exportNotification = _prefs?.getBool('exportNotification') ?? true;
    _defaultCountry = _prefs?.getString('defaultCountry') ?? 'US';
  }

  Future<void> setSafeMode(bool value) async {
    _safeMode = value;
    await _prefs?.setBool('safeMode', value);
    notifyListeners();
  }

  Future<void> setDefaultQuantity(int value) async {
    _defaultQuantity = value;
    await _prefs?.setInt('defaultQuantity', value);
    notifyListeners();
  }

  Future<void> setExportNotification(bool value) async {
    _exportNotification = value;
    await _prefs?.setBool('exportNotification', value);
    notifyListeners();
  }

  Future<void> setDefaultCountry(String value) async {
    _defaultCountry = value;
    await _prefs?.setString('defaultCountry', value);
    notifyListeners();
  }
}
