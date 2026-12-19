import 'package:flutter/material.dart';

class CameraTab extends StatelessWidget {
  const CameraTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.camera_alt, size: 96, color: Colors.teal),
          SizedBox(height: 12),
          Text('Màn hình Chụp ảnh', style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
