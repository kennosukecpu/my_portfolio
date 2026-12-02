import 'package:material_ui/material_ui.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('カウンター')),
      body: Column(
        children: [
          Text('$count'),
          ElevatedButton(
            onPressed: () {
              setState(() {
                count++;
              });
            },
            child: Text('増やす'),
          ),
        ],
      ),
    );
  }
}

int counterOver50(List<int> nums) {
  int count = 0;

  for (final n in nums) {
    if (n >= 50) {
      count++;
    }
  }
  return count;
}

List<String> namesOver30(Map<String, int> members) {
  List<String> result = [];

  for (final m in members) {
    if (m >= 30) {
      result.add(members);
    }
  }
  print(members);
}

bool contains(List<int> ids, int target) {
  for (final id in ids) {
    if (id == target) {
      return true;
    }
  }
  return false;
}

List<String> namesOver30(Map<String, int> members) {
  List<String> result = [];
  for (final m in members.entries) {
    if (m.value >= 30) {
      result.add(m.key);
    }
  }
  return result;
}

int countOver50(List<int> nums) {
  int count = 0;
  for (final n in nums) {
    if (n >= 50) {
      count++;
    }
  }
  return count;
}
