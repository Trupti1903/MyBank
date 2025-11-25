import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _userKey = 'user_data';
  static const String _loansKey = 'loans_data';

  // Save User Data
  static Future<void> saveUser(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    String userJson = jsonEncode(user);
    await prefs.setString(_userKey, userJson);
  }

  // Get User Data
  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString(_userKey);
    if (userJson == null) return null;
    return jsonDecode(userJson);
  }

  // Save a new Loan
  static Future<void> saveLoan(Map<String, dynamic> loan) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> loans = prefs.getStringList(_loansKey) ?? [];
    
    // Add timestamp and ID if not present
    loan['id'] = DateTime.now().millisecondsSinceEpoch.toString();
    loan['date'] = DateTime.now().toIso8601String();
    
    loans.add(jsonEncode(loan));
    await prefs.setStringList(_loansKey, loans);
  }

  // Get All Loans
  static Future<List<Map<String, dynamic>>> getLoans() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> loans = prefs.getStringList(_loansKey) ?? [];
    
    return loans.map((loan) {
      return jsonDecode(loan) as Map<String, dynamic>;
    }).toList();
  }

  // Clear Data (Logout)
  static Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.setBool('is_logged_in', false);
    // We might want to keep loans or clear them too
    // await prefs.remove(_loansKey); 
  }

  // Session Management
  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', value);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_logged_in') ?? false;
  }
}
