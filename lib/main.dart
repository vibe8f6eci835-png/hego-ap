import 'package:flutter/material.dart';

void main() => runApp(const HegoApp());

class HegoApp extends StatelessWidget {
  const HegoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hego Rooms',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1B1626),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7B2CBF),
          brightness: Brightness.dark,
        ),
      ),
      home: const RoomsScreen(),
    );
  }
}

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({super.key});

  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  final TextEditingController _roomCtrl = TextEditingController(text: 'room1');
  bool _joined = false;
  bool _muted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('غرف الدردشة الصوتية')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _roomCtrl,
              decoration: const InputDecoration(
                labelText: 'اسم الغرفة',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => _joined = !_joined),
                    child: Text(_joined ? 'مغادرة' : 'دخول الغرفة'),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _joined ? () => setState(() => _muted = !_muted) : null,
                  child: Text(_muted ? 'تشغيل' : 'كتم'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              _joined
                  ? 'متصل بالغرفة: ${_roomCtrl.text} (${_muted ? "مكتوم" : "المايك مفعل"})'
                  : 'غير متصل',
            ),
          ],
        ),
      ),
    );
  }
}
