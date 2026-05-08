import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../widgets/display_area.dart';
import 'history_screen.dart';
import 'settings_screen.dart';
class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  // Nút bàn phím thường
  Widget _buildButton(BuildContext context, String label, {Color? color}) {
    return ElevatedButton(
      onPressed: () {
        final provider = Provider.of<CalculatorProvider>(context, listen: false);
        if (label == 'C') {
          provider.clear();
        } else if (label == '=') {
          provider.calculate();
        } else if (label == '⌫') {
          provider.delete();
        } else {
          if (['sin', 'cos', 'tan', 'log', 'ln', '√'].contains(label)) {
            provider.add('$label(');
          } else {
            provider.add(label);
          }
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Colors.grey[800],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.zero,
      ),
      child: Text(label, style: const TextStyle(fontSize: 24, color: Colors.white)),
    );
  }

  // Nút chuyên biệt cho Memory (chữ nhỏ hơn, không có viền nổi)
  Widget _buildMemoryButton(BuildContext context, String label, CalculatorProvider provider) {
    return TextButton(
      onPressed: () {
        if (label == 'MC') provider.memoryClear();
        else if (label == 'MR') provider.memoryRecall();
        else if (label == 'M+') provider.memoryAdd();
        else if (label == 'M-') provider.memorySubtract();
      },
      child: Text(
        label,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          // Đổi màu để báo hiệu bộ nhớ đang có dữ liệu
          color: (label == 'MR' || label == 'MC') && provider.memory != 0.0
              ? Colors.orange
              : Colors.white54,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);

    final basicButtons = [
      'C', '⌫', '%', '÷',
      '7', '8', '9', '×',
      '4', '5', '6', '-',
      '1', '2', '3', '+',
      'e', '0', '.', '='
    ];

    final scientificButtons = [
      'sin', 'cos', 'tan', 'C', '⌫',
      'log', 'ln', '(', ')', '÷',
      '√', '7', '8', '9', '×',
      'π', '4', '5', '6', '-',
      '^', '1', '2', '3', '+',
      'e', '00', '0', '.', '='
    ];

    final currentButtons = provider.mode == CalculatorMode.scientific
        ? scientificButtons
        : basicButtons;
    final crossAxisCount = provider.mode == CalculatorMode.scientific ? 5 : 4;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          provider.mode == CalculatorMode.scientific ? 'Scientific' : 'Basic',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HistoryScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
          // Nút PopupMenuButton ở dưới giữ nguyên
          PopupMenuButton<CalculatorMode>(
            icon: const Icon(Icons.more_vert),
            onSelected: (mode) => provider.setMode(mode),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: CalculatorMode.basic,
                child: Text('Basic Mode'),
              ),
              const PopupMenuItem(
                value: CalculatorMode.scientific,
                child: Text('Scientific Mode'),
              ),
              const PopupMenuItem(
                value: CalculatorMode.programmer,
                child: Text('Programmer Mode'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(flex: 3, child: DisplayArea()),

            // --- HÀNG NÚT BỘ NHỚ (Mới thêm) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildMemoryButton(context, 'MC', provider),
                  _buildMemoryButton(context, 'MR', provider),
                  _buildMemoryButton(context, 'M+', provider),
                  _buildMemoryButton(context, 'M-', provider),
                ],
              ),
            ),

            Expanded(
              flex: 6,
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: currentButtons.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: provider.mode == CalculatorMode.scientific ? 1.0 : 1.2,
                  ),
                  itemBuilder: (context, index) {
                    String btn = currentButtons[index];
                    Color? btnColor;

                    if (['÷', '×', '-', '+', '='].contains(btn)) {
                      btnColor = Colors.orange;
                    } else if (['C', '⌫', '%', '(', ')'].contains(btn)) {
                      btnColor = Colors.grey[600];
                    } else if (['sin', 'cos', 'tan', 'log', 'ln', '√', 'π', '^', 'e'].contains(btn)) {
                      btnColor = Colors.indigo[400];
                    }

                    return _buildButton(context, btn, color: btnColor);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}