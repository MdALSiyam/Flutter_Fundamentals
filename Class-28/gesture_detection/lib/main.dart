import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: GesturePage()),
);

class GesturePage extends StatefulWidget {
  const GesturePage({super.key});

  @override
  State<GesturePage> createState() => _GesturePageState();
}

class _GesturePageState extends State<GesturePage> {
  String _msg = 'Tap, Double Tap, Long Press, or Swipe!';
  Color _color = Colors.teal;
  int _taps = 0;

  void _set(String msg, Color color) => setState(() {
    _msg = msg;
    _color = color;
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gesture Detection'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _msg,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () => _set('Single Tap (${++_taps})', Colors.blue),
              onDoubleTap: () => _set('Double Tap!', Colors.green),
              onLongPress: () => _set('Long Press!', Colors.orange),
              onHorizontalDragEnd: (d) {
                final v = d.primaryVelocity ?? 0;
                _set(v > 0 ? 'Swiped Right!' : 'Swiped Left!', Colors.purple);
              },
              child: Container(
                width: 220,
                height: 160,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Touch Me!',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                _taps = 0;
                _set('Tap, Double Tap, Long Press, or Swipe!', Colors.teal);
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
