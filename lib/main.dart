import 'package:flutter/material.dart';

void main() {
  runApp(const FamilyGuardApp());
}

class FamilyGuardApp extends StatelessWidget {
  const FamilyGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Family Guard',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1264E8),
        scaffoldBackgroundColor: const Color(0xFFF2F6FF),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Family Guard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF102B63),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'أمان أطفالك بين يديك',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF102B63),
            ),
          ),
          const SizedBox(height: 20),
          const FeatureCard(
            icon: Icons.location_on,
            title: 'الموقع الجغرافي',
            subtitle: 'متابعة موقع الجهاز بعد تفعيل الإذن',
          ),
          const FeatureCard(
            icon: Icons.bar_chart,
            title: 'إحصائيات الاستخدام',
            subtitle: 'متابعة وقت الشاشة والتطبيقات',
          ),
          const FeatureCard(
            icon: Icons.battery_charging_full,
            title: 'حالة الجهاز',
            subtitle: 'البطارية والاتصال',
          ),
          const FeatureCard(
            icon: Icons.videocam,
            title: 'الكاميرا المباشرة',
            subtitle: 'جلسة مشاهدة معلنة وفق موافقات Android',
          ),
          const FeatureCard(
            icon: Icons.notifications_active,
            title: 'التنبيهات',
            subtitle: 'تنبيهات الحماية المهمة',
          ),
          const SizedBox(height: 18),
          const Text(
            'النسخة الأولية: الواجهة جاهزة، والربط الفعلي بالخدمات سيُضاف في المراحل التالية.',
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF1264E8),
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}
