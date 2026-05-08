import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import '../models/calculation_history.dart';
import '../services/storage_service.dart';

enum CalculatorMode { basic, scientific, programmer }

class CalculatorProvider extends ChangeNotifier {
  String _expression = '';
  String _result = '0';
  CalculatorMode _mode = CalculatorMode.basic;

  // --- THÊM BIẾN BỘ NHỚ ---
  double _memory = 0.0;

  List<CalculationHistory> _history = [];
  final StorageService _storageService = StorageService();

  String get expression => _expression;
  String get result => _result;
  CalculatorMode get mode => _mode;
  List<CalculationHistory> get history => _history;
// --- THÊM GETTER CHO PROGRAMMER MODE ---
  String get decValue => _result.split('.')[0]; // Lấy phần nguyên
  String get hexValue => int.tryParse(decValue)?.toRadixString(16).toUpperCase() ?? '0';
  String get octValue => int.tryParse(decValue)?.toRadixString(8) ?? '0';
  String get binValue => int.tryParse(decValue)?.toRadixString(2) ?? '0';
  // Getter cho bộ nhớ để UI có thể kiểm tra xem có đang lưu số nào không
  double get memory => _memory;

  CalculatorProvider() {
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    _history = await _storageService.loadHistory();
    notifyListeners();
  }

  // ==========================================
  // CÁC HÀM XỬ LÝ BỘ NHỚ (MEMORY FUNCTIONS)
  // ==========================================

  // MC: Memory Clear (Xóa bộ nhớ)
  void memoryClear() {
    _memory = 0.0;
    notifyListeners();
  }

  // MR: Memory Recall (Gọi số từ bộ nhớ ra màn hình)
  void memoryRecall() {
    String memStr = _memory.toString();
    if (memStr.endsWith('.0')) memStr = memStr.substring(0, memStr.length - 2);
    add(memStr); // Thêm số vào biểu thức đang tính
  }

  // M+: Memory Add (Cộng kết quả hiện tại vào bộ nhớ)
  void memoryAdd() {
    if (_result != 'Error' && _result.isNotEmpty) {
      _memory += double.tryParse(_result) ?? 0.0;
      notifyListeners();
    }
  }

  // M-: Memory Subtract (Trừ kết quả hiện tại khỏi bộ nhớ)
  void memorySubtract() {
    if (_result != 'Error' && _result.isNotEmpty) {
      _memory -= double.tryParse(_result) ?? 0.0;
      notifyListeners();
    }
  }

  // ==========================================
  // CÁC HÀM CƠ BẢN VÀ TÍNH TOÁN
  // ==========================================

  void add(String value) {
    _expression += value;
    notifyListeners();
  }

  void clear() {
    _expression = '';
    _result = '0';
    notifyListeners();
  }

  void delete() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
      notifyListeners();
    }
  }

  void setMode(CalculatorMode newMode) {
    _mode = newMode;
    notifyListeners();
  }

  void calculate() {
    if (_expression.isEmpty) return;

    try {
      String finalExpression = _expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('%', '*0.01')
          .replaceAll('π', '3.141592653589793')
          .replaceAll('e', '2.718281828459045')
          .replaceAll('√', 'sqrt');

      Parser p = Parser();
      Expression exp = p.parse(finalExpression);
      ContextModel cm = ContextModel();

      double eval = exp.evaluate(EvaluationType.REAL, cm);

      _result = eval.toString();
      if (_result.endsWith('.0')) {
        _result = _result.substring(0, _result.length - 2);
      }

      final historyItem = CalculationHistory(
        expression: _expression,
        result: _result,
        timestamp: DateTime.now(),
      );
      _history.insert(0, historyItem);
      _storageService.saveHistory(_history);

    } catch (e) {
      _result = 'Error';
    }
    notifyListeners();
  }
}