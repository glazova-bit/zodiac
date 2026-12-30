import 'dart:math' as math;
import 'package:flutter/material.dart';

enum Gender { male, female }

class ZodiacPage extends StatefulWidget {
  const ZodiacPage({super.key});

  @override
  State<ZodiacPage> createState() => _ZodiacPageState();
}

class _ZodiacPageState extends State<ZodiacPage>
    with SingleTickerProviderStateMixin {
  DateTime selectedDate = DateTime(2000, 1, 1);
  Gender selectedGender = Gender.male;
  String result = '';

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  // Данные по знакам: имя, день/месяц начала, день/месяц конца,
  // символ, стихия, путь к картинке, описание для М и Ж.
  static const List<Map<String, dynamic>> signsData = [
    {
      'name': 'Козерог',
      'startDay': 1, 'startMonth': 1, 'endDay': 19, 'endMonth': 1,
      'symbol': '♑', 'element': 'Земля',
      'image': 'assets/zodiac/capricorn.jpg',
      'male': 'Мужчина-Козерог — серьёзный, надёжный, амбициозный. Строит планы и не сворачивает с пути.',
      'female': 'Женщина-Козерог — целеустремлённая, практичная, сильная. Умеет совмещать карьеру и тепло.',
    },
    {
      'name': 'Водолей',
      'startDay': 20, 'startMonth': 1, 'endDay': 18, 'endMonth': 2,
      'symbol': '♒', 'element': 'Воздух',
      'image': 'assets/zodiac/aquarius.jpg',
      'male': 'Мужчина-Водолей — оригинальный и свободный. Дружит со всеми, но по-настоящему близок с немногими.',
      'female': 'Женщина-Водолей — необычная, независимая, изобретательная. Смотрит в будущее и не боится быть собой.',
    },
    {
      'name': 'Рыбы',
      'startDay': 19, 'startMonth': 2, 'endDay': 20, 'endMonth': 3,
      'symbol': '♓', 'element': 'Вода',
      'image': 'assets/zodiac/pisces.jpg',
      'male': 'Мужчина-Рыбы — романтичный, мягкий, творческий. Обладает богатым воображением и тонкой интуицией.',
      'female': 'Женщина-Рыбы — мечтательная, нежная, чувствительная. Умеет создавать атмосферу волшебства.',
    },
    {
      'name': 'Овен',
      'startDay': 21, 'startMonth': 3, 'endDay': 19, 'endMonth': 4,
      'symbol': '♈', 'element': 'Огонь',
      'image': 'assets/zodiac/aries.jpg',
      'male': 'Мужчина-Овен — лидер, который идёт первым. Прямолинейный, страстный, не любит ждать. Ценит честность и действие больше слов.',
      'female': 'Женщина-Овен — яркая и независимая. Умеет зажигать других, но ждёт, что партнёр будет ей под стать — сильный и решительный.',
    },
    {
      'name': 'Телец',
      'startDay': 20, 'startMonth': 4, 'endDay': 20, 'endMonth': 5,
      'symbol': '♉', 'element': 'Земля',
      'image': 'assets/zodiac/taurus.jpg',
      'male': 'Мужчина-Телец — надёжный и основательный. Не торопится, но если решил — идёт до конца. Любит комфорт и вкусную еду.',
      'female': 'Женщина-Телец — тёплая, верная, практичная. Создаёт уют и умеет ценить простые радости жизни.',
    },
    {
      'name': 'Близнецы',
      'startDay': 21, 'startMonth': 5, 'endDay': 20, 'endMonth': 6,
      'symbol': '♊', 'element': 'Воздух',
      'image': 'assets/zodiac/gemini.jpg',
      'male': 'Мужчина-Близнецы — остроумный собеседник и вечный исследователь. Ему нужна свобода и интересная компания.',
      'female': 'Женщина-Близнецы — лёгкая на подъём, любопытная, обаятельная. Легко находит общий язык с любым.',
    },
    {
      'name': 'Рак',
      'startDay': 21, 'startMonth': 6, 'endDay': 22, 'endMonth': 7,
      'symbol': '♋', 'element': 'Вода',
      'image': 'assets/zodiac/cancer.jpg',
      'male': 'Мужчина-Рак — заботливый и чувствительный. Ценит семью и дом, умеет быть по-настоящему нежным.',
      'female': 'Женщина-Рак — глубокая, интуитивная, домашняя. Её сила — в умении заботиться и создавать тепло.',
    },
    {
      'name': 'Лев',
      'startDay': 23, 'startMonth': 7, 'endDay': 22, 'endMonth': 8,
      'symbol': '♌', 'element': 'Огонь',
      'image': 'assets/zodiac/leo.jpg',
      'male': 'Мужчина-Лев — царственный и щедрый. Любит внимание и умеет защищать своих.',
      'female': 'Женщина-Лев — обаятельная и уверенная. Сияет на сцене жизни и вдохновляет окружающих.',
    },
    {
      'name': 'Дева',
      'startDay': 23, 'startMonth': 8, 'endDay': 22, 'endMonth': 9,
      'symbol': '♍', 'element': 'Земля',
      'image': 'assets/zodiac/virgo.jpg',
      'male': 'Мужчина-Дева — аккуратный, умный, наблюдательный. Замечает мелочи и ценит порядок во всём.',
      'female': 'Женщина-Дева — скромная, умная, надёжная. Умеет поддерживать и доводить дело до идеала.',
    },
    {
      'name': 'Весы',
      'startDay': 23, 'startMonth': 9, 'endDay': 22, 'endMonth': 10,
      'symbol': '♎', 'element': 'Воздух',
      'image': 'assets/zodiac/libra.jpg',
      'male': 'Мужчина-Весы — галантный и уравновешенный. Ценит красоту и умеет сглаживать конфликты.',
      'female': 'Женщина-Весы — элегантная, дипломатичная, обаятельная. Стремится к гармонии в отношениях.',
    },
    {
      'name': 'Скорпион',
      'startDay': 23, 'startMonth': 10, 'endDay': 21, 'endMonth': 11,
      'symbol': '♏', 'element': 'Вода',
      'image': 'assets/zodiac/scorpio.jpg',
      'male': 'Мужчина-Скорпион — магнетический и страстный. Глубоко чувствует и не прощает предательства.',
      'female': 'Женщина-Скорпион — загадочная, сильная, интуитивная. Её притяжение чувствуется с первой встречи.',
    },
    {
      'name': 'Стрелец',
      'startDay': 22, 'startMonth': 11, 'endDay': 21, 'endMonth': 12,
      'symbol': '♐', 'element': 'Огонь',
      'image': 'assets/zodiac/sagittarius.jpg',
      'male': 'Мужчина-Стрелец — весёлый, честный, свободолюбивый. Обожает путешествия и новые впечатления.',
      'female': 'Женщина-Стрелец — оптимистичная, смелая, независимая. Не терпит ограничений и любит открытия.',
    },
  ];

  Map<String, dynamic>? getSign(int day, int month) {
  for (final s in signsData) {
    final int sDay = s['startDay'] as int;
    final int sMonth = s['startMonth'] as int;
    final int eDay = s['endDay'] as int;
    final int eMonth = s['endMonth'] as int;

    if (sMonth == eMonth) {
      // знак в пределах одного месяца (Козерог 1–19 января)
      if (month == sMonth && day >= sDay && day <= eDay) return s;
    } else {
      final bool inside = month > sMonth && month < eMonth;
      final bool afterStart = month == sMonth && day >= sDay;
      final bool beforeEnd = month == eMonth && day <= eDay;
      if (inside || afterStart || beforeEnd) return s;
    }
  }
  // 22.12 – 31.12 → Козерог
  return signsData.firstWhere((s) => s['name'] == 'Козерог');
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
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String dd = selectedDate.day.toString().padLeft(2, '0');
    final String mm = selectedDate.month.toString().padLeft(2, '0');
    final String yyyy = selectedDate.year.toString();
    final String dateText = '$dd.$mm.$yyyy';

    final Map<String, dynamic>? sign =
        result.isEmpty ? null : getSign(selectedDate.day, selectedDate.month);

    return Container(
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
          centerTitle: true,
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

                          // ----- ВЫБОР ПОЛА -----
                          const SizedBox(height: 16),
                          const Text(
                            'Выберите пол:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _genderChip(Gender.male, 'Мужчина', Icons.male),
                              const SizedBox(width: 10),
                              _genderChip(Gender.female, 'Женщина', Icons.female),
                            ],
                          ),

                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                result = getSign(
                                        selectedDate.day, selectedDate.month)![
                                    'name'];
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

                          // ----- РЕЗУЛЬТАТ -----
                          if (sign != null) ...[
                            const SizedBox(height: 24),
                            _buildResult(sign),
                          ],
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

  // Переключатель пола в стиле капсул
  Widget _genderChip(Gender g, String label, IconData icon) {
    final bool selected = selectedGender == g;
    return GestureDetector(
      onTap: () => setState(() => selectedGender = g),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? Colors.amber.withOpacity(0.9)
              : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? Colors.amber : Colors.white.withOpacity(0.4),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 18,
                color: selected ? const Color(0xFF1A237E) : Colors.white),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? const Color(0xFF1A237E) : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult(Map<String, dynamic> sign) {
    final String name = sign['name'];
    final String symbol = sign['symbol'];
    final String element = sign['element'];
    final String image = sign['image'];
    final String desc = selectedGender == Gender.male
        ? sign['male']
        : sign['female'];
    final String genderLabel =
        selectedGender == Gender.male ? 'Мужчина' : 'Женщина';

    return Column(
      children: [
        // Картинка знака (если ассета нет — покажется символ)
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            image,
            height: 140,
            width: 140,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => Container(
              height: 140,
              width: 140,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                symbol,
                style: const TextStyle(fontSize: 72, color: Colors.white),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Ваш знак — $name',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.amber,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$genderLabel · $element',
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          desc,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

// --- ЗВЁЗДЫ С БЕСШОВНЫМ МЕРЦАНИЕМ ---
class StarPainter extends CustomPainter {
  StarPainter({required this.phase});

  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(7);

    for (int i = 0; i < 150; i++) {
      final double dx = random.nextDouble() * size.width;
      final double dy = random.nextDouble() * size.height;
      final double radius = random.nextDouble() * 1.5 + 0.4;
      final double starPhase = random.nextDouble() * 2 * math.pi;
      final int speed = 1 + random.nextInt(6);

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