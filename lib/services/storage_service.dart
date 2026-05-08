import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_history.dart';

class StorageService {
  static const String _historyKey = 'calculator_history';

  // Lưu danh sách lịch sử
  Future<void> saveHistory(List<CalculationHistory> historyList) async {
    final prefs = await SharedPreferences.getInstance();
    // Giới hạn lưu 50 phép tính gần nhất theo yêu cầu Lab 3
    if (historyList.length > 50) {
      historyList = historyList.sublist(historyList.length - 50);
    }
    final String encodedData = jsonEncode(
      historyList.map((item) => item.toJson()).toList(),
    );
    await prefs.setString(_historyKey, encodedData);
  }

  // Tải danh sách lịch sử
  Future<List<CalculationHistory>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? historyString = prefs.getString(_historyKey);
    if (historyString != null) {
      final List<dynamic> decodedData = jsonDecode(historyString);
      return decodedData.map((item) => CalculationHistory.fromJson(item)).toList();
    }
    return [];
  }
}