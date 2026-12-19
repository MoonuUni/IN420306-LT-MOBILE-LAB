import 'package:flutter/material.dart';

/// Final page.
class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 3 - Cuối')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // As written in the lab spec: Navigator.pop.
            // Note: pop only goes back one step (to Page2).
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Quay lại (Navigator.pop)'),
            ),
            const SizedBox(height: 12),
            // Goes straight back to Page1 by removing routes until '/'.
            FilledButton.icon(
              onPressed: () =>
                  Navigator.popUntil(context, ModalRoute.withName('/')),
              icon: const Icon(Icons.home),
              label: const Text('Về Page 1 (popUntil)'),
            ),
          ],
        ),
      ),
    );
  }
}
