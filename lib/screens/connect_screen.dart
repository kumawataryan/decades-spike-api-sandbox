
import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../services/spike_service.dart';

class ConnectScreen extends StatefulWidget {
  const ConnectScreen({super.key});

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  final _spike = SpikeService();
  final _providerCtrl = TextEditingController(text: 'APPLE_HEALTH');
  String _log = '';

  void _append(String s) {
    setState(() => _log = '$s\n$_log');
  }

  Future<void> _connect() async {
    try {
      final res = await _spike.connectSource(provider: _providerCtrl.text.trim());
      _append('Connected: $res');
    } catch (e) {
      _append('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connect Source')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _providerCtrl,
              decoration: const InputDecoration(labelText: 'Provider (e.g., APPLE_HEALTH, GOOGLE_FIT)'),
            ),
            const SizedBox(height: 12),
            PrimaryButton(label: 'Connect', onPressed: _connect),
            const SizedBox(height: 12),
            Expanded(child: SingleChildScrollView(child: Text(_log))),
          ],
        ),
      ),
    );
  }
}
