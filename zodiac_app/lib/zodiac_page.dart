import 'dart:math' as math;
import 'package:flutter/material.dart';

class ZodiacPage extends StatefulWidget {
  const ZodiacPage({super.key});

  @override
  State<ZodiacPage> createState() => _ZodiacPageState();
}

class _ZodiacPageState extends State<ZodiacPage>
    with SingleTickerProviderStateMixin {
  DateTime selectedDate = DateTime(2000, 1, 1);
  String result = '';

  // Бесконечный цикл анимации: 0 -> 1 -> 0, каждые 3 секунды
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  // (название, день начала, месяц начала, день конца, месяц конца)
  static const List<List<dynamic>> signs = [
    ['Козерог', 1, 1, 19, 1],
    ['Водолей', 20, 1, 18, 2],
    ['Рыбы', 19, 2, 20, 3],
    ['Овен', 21, 3, 19, 4],
    ['Телец', 20, 4, 20, 5],
    ['Близнецы', 21, 5, 20, 6],
    ['Рак', 21, 6, 22, 7],
    ['Лев', 23, 7, 22, 8],
    ['Дева', 23, 8, 22, 9],
    ['Весы', 23, 9, 22, 10],
    ['Скорпион', 23, 10, 21, 11],
    ['Стрелец', 22, 11, 21, 12],
  ];

  String getZodiacSign(int day, int month) {
    for (final s in signs) {
      final String name = s[0] as String;
      final int startDay = s[1] as int;
      final int startMonth = s[2] as int;
      final int endDay = s[3] as int;
      final int endMonth = s[4] as int;

      final bool inside = month > startMonth && month < endMonth;
      final bool afterStart = month == startMonth && day >= startDay;
      final bool beforeEnd = month == endMonth && day <= endDay;

      if (inside || afterStart || beforeEnd) return name;
    }
    return 'Козерог'; // 22.12–31.12
  }

  Future<void> pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2025, 12, 31),
      locale: const Locale('ru'),
    );
    if (picked != null && picked != selectedDate) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // освобождаем анимацию
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Собираем строку даты заранее — без вложенных кавычек
    final String dd = selectedDate.day.toString().padLeft(2, '0');
    final String mm = selectedDate.month.toString().padLeft(2, '0');
    final String yyyy = selectedDate.year.toString();
    final String dateText = '$dd.$mm.$yyyy';

    return Container(
      // --- ФОН: ЗВЁЗДНОЕ НЕБО (ГРАДИЕНТ) ---
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0D1445),
            Color(0xFF1A237E),
            Color(0xFF311B92),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          centerTitle: true, // заголовок по центру
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'Определение знака зодиака',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: Stack(
          children: [
            // --- МЕРЦАЮЩИЕ ЗВЁЗДЫ (БЕЗ ШВА) ---
            Positioned.fill(
              child: RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: StarPainter(phase: _controller.value),
                    );
                  },
                ),
              ),
            ),
            // --- КАРТОЧКА ПО ЦЕНТРУ ---
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 450),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: Colors.white.withOpacity(0.25)),
                    ),
                    color: Colors.white.withOpacity(0.08),
                    elevation: 8,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.auto_awesome,
                              size: 44, color: Colors.amber),
                          const SizedBox(height: 12),
                          const Text(
                            'Выберите дату рождения:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            onPressed: pickDate,
                            icon: const Icon(Icons.calendar_today,
                                color: Colors.white),
                            label: Text(
                              dateText,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                  color: Colors.white.withOpacity(0.5)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                result =
                                    'Ваш знак — ${getZodiacSign(selectedDate.day, selectedDate.month)}';
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 32, vertical: 14),
                              backgroundColor: Colors.amber,
                              foregroundColor: const Color(0xFF1A237E),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Определить знак',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(height: 32),
                          if (result.isNotEmpty)
                            Text(
                              result,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.amber,
                              ),
                              textAlign: TextAlign.center,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- ЗВЁЗДЫ С БЕСШОВНЫМ МЕРЦАНИЕМ ---
class StarPainter extends CustomPainter {
  StarPainter({required this.phase});

  final double phase; // 0.0 .. 1.0 — текущий момент цикла анимации

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(7); // фиксированное «зерно» — звёзды не прыгают

    for (int i = 0; i < 150; i++) {
      final double dx = random.nextDouble() * size.width;
      final double dy = random.nextDouble() * size.height;
      final double radius = random.nextDouble() * 1.5 + 0.4;
      // Каждая звезда мерцает со своей случайной фазой...
      final double starPhase = random.nextDouble() * 2 * math.pi;
      // ...но с ЦЕЛЫМ числом волн за цикл — иначе на стыке цикла виден скачок
      final int speed = 1 + random.nextInt(6); // 1..6 волн за цикл

      // Синусоида: яркость плавно ходит между 0.15 и 0.9
      final double brightness = 0.15 +
          0.75 *
              (0.5 +
                  0.5 *
                      math.sin(
                          starPhase + phase * speed * 2 * math.pi));

      canvas.drawCircle(
        Offset(dx, dy),
        radius,
        Paint()..color = Colors.white.withOpacity(brightness),
      );
    }
  }

  @override
  bool shouldRepaint(covariant StarPainter oldDelegate) =>
      oldDelegate.phase != phase;
}
