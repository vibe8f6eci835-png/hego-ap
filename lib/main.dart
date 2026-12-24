import 'package:flutter/material.dart';

void main() {
  runApp(const HegoApp());
}

class HegoApp extends StatelessWidget {
  const HegoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hego',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFFC107),
      ),
      home: const HomeHubScreen(),
    );
  }
}

class CreatorAccount {
  static const String name = 'المنشئ';
  static const int level = 999;
  static const String coinsLabel = '∞';
  static const bool isCreator = true;
}

class HomeHubScreen extends StatefulWidget {
  const HomeHubScreen({super.key});

  @override
  State<HomeHubScreen> createState() => _HomeHubScreenState();
}

class _HomeHubScreenState extends State<HomeHubScreen> {
  int _navIndex = 0;
  String _selectedFilter = 'جذاب';

  final List<String> _filters = [
    'جذاب',
    'خصيصاً لك',
    'سوريا',
    'غرفة ألعاب',
  ];

  final List> _games = [
    {'name': 'ليدو', 'players': '1313'},
    {'name': 'دومينو', 'players': '946'},
    {'name': 'UNO', 'players': '457'},
    {'name': 'Carrom Pool', 'players': '1795'},
    {'name': 'EightBall', 'players': '546'},
    {'name': 'Okey 101', 'players': '21'},
  ];

  final List> _rooms = [
    {'id': 'room1', 'title': 'سهرة حلب والصوتيات', 'count': '49'},
    {'id': 'room2', 'title': 'دردشة مفتوحة VIP', 'count': '53'},
    {'id': 'room3', 'title': 'تحدي الألعاب', 'count': '31'},
    {'id': 'room4', 'title': 'مجلس المنشئ', 'count': '88'},
  ];

  void _openVoiceRoom(String roomId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => VoiceRoomScreen(initialRoom: roomId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8DC),
        appBar: AppBar(
          backgroundColor: const Color(0xFFFFD54F),
          elevation: 0,
          title: Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.black87,
                child: Icon(Icons.workspace_premium, color: Colors.amber),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${CreatorAccount.name} • LV.${CreatorAccount.level}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const Text(
                    'حساب منشئ مفعل',
                    style: TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: const [
                  Icon(Icons.monetization_on, color: Colors.orange, size: 18),
                  SizedBox(width: 4),
                  Text(
                    CreatorAccount.coinsLabel,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: _buildBody(),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _navIndex,
          onDestinationSelected: (i) {
            if (i == 1) {
              _openVoiceRoom('room1');
              return;
            }
            setState(() => _navIndex = i);
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.mic), label: 'الصوت'),
            NavigationDestination(icon: Icon(Icons.chat_bubble), label: 'الرسائل'),
            NavigationDestination(icon: Icon(Icons.person), label: 'حسابي'),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_navIndex == 2) {
      return const Center(child: Text('الرسائل (وضع المنشئ)'));
    }
    if (_navIndex == 3) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.verified, size: 64, color: Colors.amber),
            SizedBox(height: 12),
            Text(
              'حساب المنشئ — أعلى لفل (${CreatorAccount.level})',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text('النقاط: ${CreatorAccount.coinsLabel}'),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Row(
          children: [
            _quickCard('التصنيفات', Colors.orange),
            const SizedBox(width: 8),
            _quickCard('مهمة النمو', Colors.blue),
            const SizedBox(width: 8),
            _quickCard('الإنجازات', Colors.deepPurple),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'هيا بنا لنلعب',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            OutlinedButton.icon(
              onPressed: () => _openVoiceRoom('creator_room'),
              icon: const Icon(Icons.add_home_work),
              label: const Text('إنشاء'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _games.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.4,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (_, i) {
            final g = _games[i];
            return InkWell(
              onTap: () => _openVoiceRoom('game_${g['name']}'),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(g['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('متواجد: ${g['players']}', style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        const Text(
          'اكتشف',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: _filters.map((f) {
            final selected = f == _selectedFilter;
            return ChoiceChip(
              label: Text(f),
              selected: selected,
              onSelected: (_) => setState(() => _selectedFilter = f),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _rooms.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.25,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (_, i) {
            final r = _rooms[i];
            return InkWell(
              onTap: () => _openVoiceRoom(r['id']!),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF231F2E),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${r['count']} 👤',
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      r['title']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _quickCard(String title, Color color) {
    return Expanded(
      child: Container(
        height: 68,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color.withOpacity(0.18),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class VoiceRoomScreen extends StatefulWidget {
  final String initialRoom;
  const VoiceRoomScreen({super.key, required this.initialRoom});

  @override
  State<VoiceRoomScreen> createState() => _VoiceRoomScreenState();
}

class _VoiceRoomScreenState extends State<VoiceRoomScreen> {
  late final TextEditingController _controller;
  bool _muted = false;
  bool _connected = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialRoom);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF181421),
        appBar: AppBar(
          backgroundColor: const Color(0xFF181421),
          foregroundColor: Colors.white,
          title: const Text('غرف الدردشة الصوتية'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'اسم الغرفة',
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () => setState(() => _connected = !_connected),
                      child: Text(_connected ? 'مغادرة الغرفة' : 'دخول الغرفة'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () => setState(() => _muted = !_muted),
                    child: Text(_muted ? 'إلغاء الكتم' : 'كتم'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                _connected ? 'متصل كمنشئ (LV.${CreatorAccount.level})' : 'غير متصل',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
