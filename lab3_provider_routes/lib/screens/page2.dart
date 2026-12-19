import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/container_dimension_controller.dart';
import 'page3.dart';

/// Intermediate page.
class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    // Shows that the global state is shared across pages.
    final radius = context.watch<ContainerDimensionController>().radius;

    return Scaffold(
      appBar: AppBar(title: const Text('Page 2 - Trung gian')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Bán kính đang lưu trong Provider: ${radius.toInt()} px',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              // Page2 -> Page3 via MaterialPageRoute.
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const Page3(),
                  settings: const RouteSettings(name: '/third'),
                ),
              ),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Sang Page 3 (MaterialPageRoute)'),
            ),
          ],
        ),
      ),
    );
  }
}
