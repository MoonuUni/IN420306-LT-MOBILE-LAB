import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 1 - Profile Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F8),
      appBar: AppBar(
        title: const Text('Hồ sơ cá nhân'),
        centerTitle: true,
      ),
      body: const Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: ProfileCard(
            fullName: 'Đỗ Văn Tuấn Tú',
            studentId: '0024415968',
            major: 'Công nghệ Thông tin',
            school: 'Trường Đại học Đồng Tháp',
            email: '0024415968@dthu.edu.vn',
            avatarUrl: 'https://s3.motionalhub.xyz/imgs/IMG_4386.jpg',
          ),
        ),
      ),
    );
  }
}

/// A styled card built only from basic widgets:
/// Container + BoxDecoration, Padding, SizedBox, Image.network and Text.
class ProfileCard extends StatelessWidget {
  final String fullName;
  final String studentId;
  final String major;
  final String school;
  final String email;
  final String avatarUrl;

  const ProfileCard({
    super.key,
    required this.fullName,
    required this.studentId,
    required this.major,
    required this.school,
    required this.email,
    required this.avatarUrl,
  });

  static const double _avatarSize = 120;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5C6BC0), Color(0xFF26C6DA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 24,
            spreadRadius: 2,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildAvatar(),
            const SizedBox(height: 20),
            Text(
              fullName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'MSSV: $studentId',
              style: TextStyle(
                fontSize: 15,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _InfoRow(icon: Icons.school, text: major),
                  const SizedBox(height: 10),
                  _InfoRow(icon: Icons.account_balance, text: school),
                  const SizedBox(height: 10),
                  _InfoRow(icon: Icons.email_outlined, text: email),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.network(
          avatarUrl,
          width: _avatarSize,
          height: _avatarSize,
          fit: BoxFit.cover,
          // Fallback so the card still looks right when offline.
          errorBuilder: (context, error, stackTrace) => const SizedBox(
            width: _avatarSize,
            height: _avatarSize,
            child: Icon(Icons.person, size: 64, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF5C6BC0)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 15, color: Color(0xFF37474F)),
          ),
        ),
      ],
    );
  }
}
