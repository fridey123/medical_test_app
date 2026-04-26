import 'package:flutter/material.dart';
import 'models/test_model.dart';
import 'screens/test_screen.dart';
// Запуск и главный экран с выбором тестов
void main() {
  runApp(const MedicalTestApp());
}

class MedicalTestApp extends StatelessWidget {
  const MedicalTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Медицинские тесты',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Медицинские тесты'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildTestCard(
              context,
              'Тест на депрессию',
              'Оцените свое эмоциональное состояние за последние 2 недели',
              Icons.mood_bad,
              Colors.purple,
              () => _startTest(context, TestData.depressionTest),
            ),
            const SizedBox(height: 16),
            _buildTestCard(
              context,
              'Тест на тревожность',
              'Оцените уровень вашей тревожности',
              Icons.psychology,
              Colors.orange,
              () => _startTest(context, TestData.anxietyTest),
            ),
            const SizedBox(height: 16),
            _buildTestCard(
              context,
              'Тест на усталость',
              'Проверьте уровень хронической усталости',
              Icons.favorite,
              Colors.red,
              () => _startTest(context, TestData.fatigueTest),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestCard(BuildContext context, String title, String description,
      IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color, color.withValues(alpha: 0.7)],
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, size: 40, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  void _startTest(BuildContext context, MedicalTest test) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TestScreen(test: test),
      ),
    );
  }
}