import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'login_screen.dart';

class FactScreen extends StatefulWidget {
  static const routeName = '/fact';

  const FactScreen({super.key});

  @override
  State<FactScreen> createState() => _FactScreenState();
}

class _FactScreenState extends State<FactScreen> {
  // Stored in state so rebuilds don't fire a new request.
  late Future<String?> _factFuture;

  @override
  void initState() {
    super.initState();
    _factFuture = ApiService.getRandomFact();
  }

  void _refresh() {
    setState(() => _factFuture = ApiService.getRandomFact());
  }

  @override
  Widget build(BuildContext context) {
    final userName = ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      appBar: AppBar(
        title: Text(userName == null ? 'Cat Fact' : 'Xin chào, $userName'),
        actions: [
          IconButton(
            tooltip: 'Đăng xuất',
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              LoginScreen.routeName,
            ),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            elevation: 4,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 220),
              padding: const EdgeInsets.all(24),
              alignment: Alignment.center,
              child: FutureBuilder<String?>(
                future: _factFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }
                  if (snapshot.hasError) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline,
                            color: Colors.red, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          snapshot.error.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    );
                  }
                  if (snapshot.hasData && snapshot.data != null) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.pets, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          snapshot.data!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    );
                  }
                  return const Text('Không có dữ liệu');
                },
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _refresh,
        icon: const Icon(Icons.refresh),
        label: const Text('Làm mới'),
      ),
    );
  }
}
