import 'package:flutter/material.dart';

void main() {
  runApp(const WingoApp());
}

class WingoApp extends StatelessWidget {
  const WingoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wingo Analysis',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101827),
      ),
      home: const WingoHome(),
    );
  }
}

class WingoHome extends StatefulWidget {
  const WingoHome({super.key});

  @override
  State<WingoHome> createState() => _WingoHomeState();
}

class _WingoHomeState extends State<WingoHome> {
  final List<int> history = [];
  int selected = 0;

  String colorName(int n) {
    if (n == 0 || n == 5) return 'Violet + ${n == 0 ? "Red" : "Green"}';
    return [1, 3, 7, 9].contains(n) ? 'Green' : 'Red';
  }

  String sizeName(int n) => n >= 5 ? 'BIG' : 'SMALL';

  Color resultColor(int n) {
    if (n == 0 || n == 5) return Colors.purple;
    return [1, 3, 7, 9].contains(n)
        ? Colors.green
        : Colors.red;
  }

  int countColor(String color) {
    return history.where((n) {
      if (color == 'Green') return [1, 3, 7, 9, 5].contains(n);
      if (color == 'Red') return [2, 4, 6, 8, 0].contains(n);
      return n == 0 || n == 5;
    }).length;
  }

  int countSize(String size) {
    return history.where((n) =>
      size == 'BIG' ? n >= 5 : n < 5).length;
  }

  String percent(int count) {
    if (history.isEmpty) return '0.0%';
    return '${(count * 100 / history.length).toStringAsFixed(1)}%';
  }

  void addResult() {
    setState(() {
      history.insert(0, selected);
    });
  }

  Widget statCard(String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: const Color(0xFF202D40),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Text(title, style: TextStyle(color: color)),
              const SizedBox(height: 8),
              Text(value,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WINGO 1 MINUTE'),
        backgroundColor: const Color(0xFF202D40),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          const Text(
            'ANALYSIS DASHBOARD',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          Row(children: [
            statCard('RED', percent(countColor('Red')), Colors.red),
            statCard('GREEN', percent(countColor('Green')), Colors.green),
          ]),
          Row(children: [
            statCard('BIG', percent(countSize('BIG')), Colors.orange),
            statCard('SMALL', percent(countSize('SMALL')), Colors.blue),
          ]),

          Card(
            color: const Color(0xFF202D40),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text('ENTER LAST RESULT',
                      style: TextStyle(fontSize: 17)),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 9,
                    runSpacing: 9,
                    children: List.generate(10, (n) {
                      return ChoiceChip(
                        label: Text('$n'),
                        selected: selected == n,
                        selectedColor: resultColor(n),
                        onSelected: (_) {
                          setState(() => selected = n);
                        },
                      );
                    }),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: addResult,
                      child: const Text('ADD RESULT'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),
          const Text('NUMBER STATISTICS',
              style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),

          ...List.generate(10, (n) {
            final count = history.where((x) => x == n).length;
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: resultColor(n),
                child: Text('$n',
                    style: const TextStyle(color: Colors.white)),
              ),
              title: Text('Number $n'),
              trailing: Text('$count times  |  ${percent(count)}'),
            );
          }),

          const Divider(color: Colors.white24),
          const Text('RESULT HISTORY',
              style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),

          if (history.isEmpty)
            const Text('No results added yet')
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: history.map((n) {
                return Chip(
                  backgroundColor: resultColor(n),
                  label: Text(
                    '$n  ${sizeName(n)}',
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              }).toList(),
            ),

          TextButton(
            onPressed: () {
              setState(() => history.clear());
            },
            child: const Text('CLEAR HISTORY'),
          ),

          const Text(
            'Statistics describe past entries only. '
            'They cannot predict the next result.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
