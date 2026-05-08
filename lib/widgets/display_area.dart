import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class DisplayArea extends StatelessWidget {
  const DisplayArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CalculatorProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(24),
          alignment: Alignment.bottomRight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Biểu thức đang nhập
              Text(
                provider.expression.isEmpty ? '' : provider.expression,
                style: const TextStyle(fontSize: 32, color: Colors.grey),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),

              // Kết quả chính
              Text(
                provider.result,
                style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              // --- THÊM PHẦN HIỂN THỊ CHO PROGRAMMER MODE ---
              if (provider.mode == CalculatorMode.programmer) ...[
                const Divider(height: 32, thickness: 1),
                _buildBaseText('HEX', provider.hexValue, Colors.orange),
                _buildBaseText('DEC', provider.decValue, Colors.blue),
                _buildBaseText('OCT', provider.octValue, Colors.green),
                _buildBaseText('BIN', provider.binValue, Colors.purple),
              ]
            ],
          ),
        );
      },
    );
  }

  // Hàm tạo dòng chữ hiển thị hệ cơ số cho gọn
  Widget _buildBaseText(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          Text(value, style: const TextStyle(fontSize: 18, fontFamily: 'monospace')),
        ],
      ),
    );
  }
}