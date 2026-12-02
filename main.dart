import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const WaterTrackerApp());
}

class WaterTrackerApp extends StatelessWidget {
  const WaterTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color fuchsiaPrimary = Color(0xFFD946EF);
    const Color softPinkBg = Color(0xFFFDF2F8);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Water Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: fuchsiaPrimary,
          primary: fuchsiaPrimary,
          secondary: Colors.purple,
          surface: softPinkBg,
        ),
        scaffoldBackgroundColor: softPinkBg,
        useMaterial3: true,
      ),
      home: const WaterCounterScreen(),
    );
  }
}

class WaterCounterScreen extends StatefulWidget {
  const WaterCounterScreen({super.key});

  @override
  State<WaterCounterScreen> createState() => _WaterCounterScreenState();
}

class _WaterCounterScreenState extends State<WaterCounterScreen> {
  static const int _dailyGoal = 5;
  int _cupCount = 0;

  String get _statusMessage {
    if (_cupCount == 0) {
      return 'Start your first cup!';
    } else if (_cupCount < 3) {
      return 'Keep going 💪';
    } else if (_cupCount <= 4) {
      return 'Almost there! 🔥';
    } else {
      return 'Daily Goal Reached! 🎉';
    }
  }

  bool get _isGoalReached => _cupCount == _dailyGoal;

  void _incrementCup() {
    if (_cupCount < _dailyGoal) {
      setState(() {
        _cupCount++;
      });
    }
  }

  void _decrementCup() {
    if (_cupCount > 0) {
      setState(() {
        _cupCount--;
      });
    }
  }

  void _resetCounter() {
    setState(() {
      _cupCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color fuchsia = Color(0xFFD946EF);
    const Color deepPurple = Color(0xFF7E22CE);
    const Color softRose = Color(0xFFFCE7F3);
    const Color goalBg = Color(0xFFF3E8FF);
    const Color goalBorder = Color(0xFFC026D3);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daily Hydration Tracker',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFEC4899), Color(0xFF9333EA)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Counter Card with Goal Highlight
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
              decoration: BoxDecoration(
                color: _isGoalReached ? goalBg : softRose,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: _isGoalReached ? goalBorder : const Color(0xFFF472B6),
                  width: _isGoalReached ? 3.5 : 1.5,
                ),
                boxShadow: _isGoalReached
                    ? [
                  BoxShadow(
                    color: fuchsia.withValues(alpha: 0.32),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ]
                    : [
                  BoxShadow(
                    color: Colors.pink.withValues(alpha: 0.10),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                    _isGoalReached ? Icons.emoji_events : Icons.local_drink,
                    size: 50,
                    color: _isGoalReached ? goalBorder : fuchsia,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '$_cupCount / $_dailyGoal Cups',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: _isGoalReached ? deepPurple : const Color(0xFF9D174D),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _statusMessage,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: _isGoalReached ? goalBorder : const Color(0xFFBE185D),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),

            // +1 and -1 Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: _cupCount > 0 ? _decrementCup : null,
                    icon: const Icon(Icons.remove),
                    label: const Text('-1 Cup'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFF3E8FF),
                      foregroundColor: deepPurple,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _cupCount < _dailyGoal ? _incrementCup : null,
                    icon: const Icon(Icons.add),
                    label: const Text('+1 Cup'),
                    style: FilledButton.styleFrom(
                      backgroundColor: fuchsia,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Reset Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _cupCount > 0 ? _resetCounter : null,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Counter'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: deepPurple,
                  side: const BorderSide(color: Color(0xFFE879F9), width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
