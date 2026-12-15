import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GenAApp());
}

class GenAApp extends StatelessWidget {
  const GenAApp({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF080D1C);
    const cyan = Color(0xFF16C9F5);
    return MaterialApp(
      title: 'GenA',
      debugShowCheckedModeBanner: false,
      locale: const Locale('fa'),
      supportedLocales: const [Locale('fa'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(
          seedColor: cyan,
          brightness: Brightness.dark,
          surface: const Color(0xFF101A31),
        ),
        useMaterial3: true,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: GenAHomePage(),
      ),
    );
  }
}

class GenAHomePage extends StatelessWidget {
  const GenAHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GenA', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Center(child: Text('GENERATION ALPHA')),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 28),
          const Text(
            'محتوای حرفه‌ای\nبرای فروشگاهت بساز.',
            style: TextStyle(fontSize: 30, height: 1.7, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            'محصولاتت را مدیریت کن و برای معرفی آن‌ها پوستر، استوری و متن تبلیغاتی بساز.',
            style: TextStyle(color: Colors.white.withValues(alpha: .65), height: 2),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: null,
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: const Text('افزودن اولین محصول'),
          ),
          const SizedBox(height: 18),
          const _FeatureTile(
            icon: Icons.inventory_2_outlined,
            title: 'مدیریت محصولات',
            subtitle: 'محصولات و تصاویر فروشگاهت را یک‌جا نگه دار.',
          ),
          const _FeatureTile(
            icon: Icons.auto_awesome_outlined,
            title: 'استودیوی محتوا',
            subtitle: 'پوستر و استوری تبلیغاتی با قالب‌های آماده.',
          ),
          const _FeatureTile(
            icon: Icons.edit_note_outlined,
            title: 'متن هوشمند',
            subtitle: 'کپشن و توضیحات آماده معرفی محصول.',
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF16C9F5), size: 28),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
