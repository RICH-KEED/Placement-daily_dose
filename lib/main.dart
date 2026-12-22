import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/roadmap_data.dart';

void main() => runApp(const PlacementDoseApp());

class PlacementDoseApp extends StatelessWidget {
  const PlacementDoseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Placement Dose',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF09090B),
        colorScheme: const ColorScheme.dark(
          surface: Color(0xFF111114),
          primary: Color(0xFF10B981),
          secondary: Color(0xFF27272A),
        ),
        useMaterial3: true,
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const _prefsKey = 'abhineet_placement_dose_flutter_v1';
  int _tabIndex = 0;
  int _selectedWeek = 1;
  bool _showSql = true;
  int _cardIndex = 0;
  bool _cardFlipped = false;

  Map<String, bool> _todayChecks = {'bus': false, 'b1': false, 'b2': false, 'b3': false, 'wknd': false};
  Map<String, int> _sqlSolved = {};
  Map<String, int> _lcSolved = {};
  Map<String, String> _skillStatus = {};
  Map<String, String> _projStatus = {};

  int _timerSec = 45 * 60;
  bool _timerRunning = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw == null) return;
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      setState(() {
        _selectedWeek = (data['week'] as int?) ?? 1;
        _todayChecks = Map<String, bool>.from(data['todayChecks'] ?? _todayChecks);
        _sqlSolved = Map<String, int>.from(data['sql'] ?? {});
        _lcSolved = Map<String, int>.from(data['lc'] ?? {});
        _skillStatus = Map<String, String>.from(data['skills'] ?? {});
        _projStatus = Map<String, String>.from(data['proj'] ?? {});
      });
    } catch (_) {}
  }

  Future<void> _saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode({
      'week': _selectedWeek,
      'todayChecks': _todayChecks,
      'sql': _sqlSolved,
      'lc': _lcSolved,
      'skills': _skillStatus,
      'proj': _projStatus,
    }));
  }

  void _toggleTimer() {
    if (_timerRunning) {
      _timer?.cancel();
      setState(() => _timerRunning = false);
      return;
    }
    setState(() => _timerRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_timerSec > 0) {
        setState(() => _timerSec--);
      } else {
        t.cancel();
        setState(() => _timerRunning = false);
      }
    });
  }

  String _nextStatus(String curr) => curr == 'Not Started' ? 'In Progress' : (curr == 'In Progress' ? 'Done' : 'Not Started');

  String _clock(int s) => '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final pages = [_buildToday(), _buildBus(), _buildTrackers(), _buildSkills(), _buildProjects()];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF09090B),
        title: Text('Placement Dose • Wk $_selectedWeek', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ),
      body: pages[_tabIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF111114),
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today_outlined), label: 'Today'),
          NavigationDestination(icon: Icon(Icons.directions_bus_outlined), label: '8AM Bus'),
          NavigationDestination(icon: Icon(Icons.code_outlined), label: 'SQL/LC'),
          NavigationDestination(icon: Icon(Icons.layers_outlined), label: 'SD & AI'),
          NavigationDestination(icon: Icon(Icons.folder_outlined), label: 'Projects'),
        ],
      ),
    );
  }

  Widget _buildToday() {
    final wk = roadmapWeeks[_selectedWeek - 1];
    final rows = [
      ('bus', '8:00 AM Bus (40m)', wk.bus),
      ('b1', '8:30 PM Block 1 (45m)', wk.block1),
      ('b2', '9:15 PM Block 2 (60m)', wk.block2),
      ('b3', '10:15 PM Block 3 (40m)', wk.block3),
      ('wknd', 'Weekend Sprint (5-6h)', wk.weekend),
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF111114),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: () { if (_selectedWeek > 1) { setState(() => _selectedWeek--); _saveState(); } }, icon: const Icon(Icons.chevron_left)),
                Column(children: [
                  Text('Week ${wk.week} • ${wk.date}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(wk.phase, style: const TextStyle(fontSize: 12, color: Color(0xFF10B981))),
                ]),
                IconButton(onPressed: () { if (_selectedWeek < 27) { setState(() => _selectedWeek++); _saveState(); } }, icon: const Icon(Icons.chevron_right)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...rows.map((r) => CheckboxListTile(
          tileColor: const Color(0xFF111114),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          value: _todayChecks[r.$1] ?? false,
          onChanged: (v) { setState(() => _todayChecks[r.$1] = v ?? false); _saveState(); },
          title: Text(r.$2, style: const TextStyle(fontSize: 12, color: Colors.white60)),
          subtitle: Text(r.$3, style: const TextStyle(fontSize: 14, color: Colors.white)),
        )),
        const SizedBox(height: 12),
        Card(
          color: const Color(0xFF111114),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_clock(_timerSec), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'monospace')),
                Row(children: [
                  FilledButton(onPressed: _toggleTimer, child: Text(_timerRunning ? 'Pause' : 'Start')),
                  const SizedBox(width: 8),
                  OutlinedButton(onPressed: () { _timer?.cancel(); setState(() { _timerRunning = false; _timerSec = 45 * 60; }); }, child: const Text('Reset')),
                ]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBus() {
    final c = busFlashcards[_cardIndex];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _cardFlipped = !_cardFlipped),
              child: Card(
                color: const Color(0xFF111114),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${c.cat} • ${_cardFlipped ? "ANSWER" : "TAP TO FLIP"}', style: const TextStyle(fontSize: 12, color: Color(0xFF10B981))),
                      const SizedBox(height: 16),
                      Text(_cardFlipped ? c.answer : c.question, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(onPressed: () => setState(() { _cardIndex = (_cardIndex - 1 + busFlashcards.length) % busFlashcards.length; _cardFlipped = false; }), child: const Text('Prev')),
              Text('${_cardIndex + 1} / ${busFlashcards.length}'),
              FilledButton(onPressed: () => setState(() { _cardIndex = (_cardIndex + 1) % busFlashcards.length; _cardFlipped = false; }), child: const Text('Next')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackers() {
    final list = _showSql ? sql50Categories : lc75Categories;
    final store = _showSql ? _sqlSolved : _lcSolved;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SegmentedButton<bool>(
            segments: const [ButtonSegment(value: true, label: Text('SQL 50')), ButtonSegment(value: false, label: Text('LeetCode 75'))],
            selected: {_showSql},
            onSelectionChanged: (s) => setState(() => _showSql = s.first),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: list.length,
            itemBuilder: (_, i) {
              final cat = list[i];
              final val = store[cat.id] ?? 0;
              return Card(
                color: const Color(0xFF111114),
                child: ListTile(
                  title: Text('${cat.name} (${cat.week})', style: const TextStyle(fontSize: 14)),
                  subtitle: Text(cat.note, style: const TextStyle(fontSize: 12, color: Colors.white54)),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(onPressed: () { if (val > 0) { setState(() => store[cat.id] = val - 1); _saveState(); } }, icon: const Icon(Icons.remove)),
                    Text('$val/${cat.target}'),
                    IconButton(onPressed: () { if (val < cat.target) { setState(() => store[cat.id] = val + 1); _saveState(); } }, icon: const Icon(Icons.add)),
                  ]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSkills() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: skillMatrix.length,
      itemBuilder: (_, i) {
        final s = skillMatrix[i];
        final st = _skillStatus[s.id] ?? 'Not Started';
        return Card(
          color: const Color(0xFF111114),
          child: ListTile(
            title: Text(s.name, style: const TextStyle(fontSize: 14)),
            subtitle: Text('${s.domain} • ${s.slot}', style: const TextStyle(fontSize: 12, color: Colors.white54)),
            trailing: ActionChip(label: Text(st), onPressed: () { setState(() => _skillStatus[s.id] = _nextStatus(st)); _saveState(); }),
          ),
        );
      },
    );
  }

  Widget _buildProjects() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: projectMilestones.length,
      itemBuilder: (_, i) {
        final m = projectMilestones[i];
        final st = _projStatus[m.id] ?? 'Not Started';
        return Card(
          color: const Color(0xFF111114),
          child: ListTile(
            title: Text(m.title, style: const TextStyle(fontSize: 14)),
            subtitle: Text('${m.project} • ${m.weeks}', style: const TextStyle(fontSize: 12, color: Colors.white54)),
            trailing: ActionChip(label: Text(st), onPressed: () { setState(() => _projStatus[m.id] = _nextStatus(st)); _saveState(); }),
          ),
        );
      },
    );
  }
}
