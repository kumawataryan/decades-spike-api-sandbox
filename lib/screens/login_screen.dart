
import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Decades Spike Sandbox')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Welcome', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Spike SDK integration sandbox for Decades.'),
            const Spacer(),
            PrimaryButton(
              label: 'Continue',
              onPressed: () => Navigator.of(context).pushNamed('/home'),
            ),
          ],
        ),
      ),
    );
  }
}
