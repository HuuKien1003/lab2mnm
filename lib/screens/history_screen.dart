import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculation History'),
      ),
      body: provider.history.isEmpty
          ? const Center(child: Text('No history yet.', style: TextStyle(fontSize: 18)))
          : ListView.builder(
        itemCount: provider.history.length,
        itemBuilder: (context, index) {
          final item = provider.history[index];
          return ListTile(
            title: Text(item.expression, style: const TextStyle(fontSize: 20)),
            subtitle: Text('=${item.result}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
          );
        },
      ),
    );
  }
}