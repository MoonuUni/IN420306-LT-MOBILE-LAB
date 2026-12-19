import 'package:flutter/material.dart';

/// Step 2: DefaultTabController with 3 travel tabs.
/// TabBar and TabBarView stay in sync on tap and on swipe.
class TravelTabsScreen extends StatelessWidget {
  const TravelTabsScreen({super.key});

  static const _tabs = <(IconData, String)>[
    (Icons.directions_car, 'Xe hơi'),
    (Icons.directions_transit, 'Tàu hỏa'),
    (Icons.directions_bike, 'Xe đạp'),
  ];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return DefaultTabController(
      length: _tabs.length,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: TabBar(
              tabs: [
                for (final (icon, label) in _tabs)
                  Tab(icon: Icon(icon), text: label),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                for (final (icon, label) in _tabs)
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 160, color: color),
                        const SizedBox(height: 12),
                        Text(label, style: const TextStyle(fontSize: 22)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
