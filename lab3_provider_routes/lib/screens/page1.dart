import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../controllers/container_dimension_controller.dart';

/// Start page: circle resizing demo with Provider + navigation to Page2.
class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final _radiusController = TextEditingController();

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _onUpdatePressed() {
    final controller = context.read<ContainerDimensionController>();
    final ok = controller.tryUpdateFromInput(_radiusController.text);
    if (ok) FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 1 - Khởi đầu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Only this subtree rebuilds when the radius changes.
            Consumer<ContainerDimensionController>(
              builder: (context, controller, _) {
                final size = controller.radius * 2;
                return Column(
                  children: [
                    SizedBox(
                      height: ContainerDimensionController.maxRadius * 2,
                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: size,
                          height: size,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Bán kính hiện tại: ${controller.radius.toInt()} px',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Consumer<ContainerDimensionController>(
              builder: (context, controller, _) => TextField(
                controller: _radiusController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) => controller.clearError(),
                onSubmitted: (_) => _onUpdatePressed(),
                decoration: InputDecoration(
                  labelText: 'Bán kính mới (10 - 200)',
                  border: const OutlineInputBorder(),
                  errorText: controller.errorText, // red text below the field
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onUpdatePressed,
                child: const Text('Cập nhật'),
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              // Page1 -> Page2 via a named route.
              onPressed: () => Navigator.pushNamed(context, '/second'),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Sang Page 2 (pushNamed)'),
            ),
          ],
        ),
      ),
    );
  }
}
