
import 'dart:convert';
import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../services/spike_service.dart';

class DataViewScreen extends StatefulWidget {
  const DataViewScreen({super.key});

  @override
  State<DataViewScreen> createState() => _DataViewScreenState();
}

class _DataViewScreenState extends State<DataViewScreen> {
  final _spike = SpikeService();
  final _userCtrl = TextEditingController(text: 'demo_user');
  final _startCtrl = TextEditingController();
  final _endCtrl = TextEditingController();
  List<dynamic> _data = [];
  String? _error;

  Future<void> _fetch() async {
    setState(() { _error = null; });
    try {
      final result = await _spike.getDailySummary(
        userId: _userCtrl.text.trim(),
        startDate: _startCtrl.text.isEmpty ? null : _startCtrl.text.trim(),
        endDate: _endCtrl.text.isEmpty ? null : _endCtrl.text.trim(),
      );
      setState(() => _data = result);
    } catch (e) {
      setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Data')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(controller: _userCtrl, decoration: const InputDecoration(labelText: 'User ID')),
            const SizedBox(height: 8),
            TextField(controller: _startCtrl, decoration: const InputDecoration(labelText: 'Start Date (YYYY-MM-DD)')),
            const SizedBox(height: 8),
            TextField(controller: _endCtrl, decoration: const InputDecoration(labelText: 'End Date (YYYY-MM-DD)')),
            const SizedBox(height: 12),
            PrimaryButton(label: 'Fetch', onPressed: _fetch),
            if (_error != null) Padding(padding: const EdgeInsets.only(top:8), child: Text(_error!, style: const TextStyle(color: Colors.red))),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _data.length,
                itemBuilder: (_, i) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(const JsonEncoder.withIndent('  ').convert(_data[i])),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
