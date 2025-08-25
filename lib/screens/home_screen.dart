
import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../services/spike_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _spike = SpikeService();
  String _status = 'Not initialized';

  Future<void> _init() async {
    try {
      await _spike.initialize();
      setState(() => _status = 'Initialized');
    } catch (e) {
      setState(() => _status = 'Init error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Status: $_status'),
            const SizedBox(height: 12),
            PrimaryButton(label: 'Initialize Spike', onPressed: _init),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'Connect Source',
              onPressed: () => Navigator.of(context).pushNamed('/connect'),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'View Daily Data',
              onPressed: () => Navigator.of(context).pushNamed('/data'),
            ),
          ],
        ),
      ),
    );
  }
}
