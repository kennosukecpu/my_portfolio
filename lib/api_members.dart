import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MaterialApp(home: MemberApiPage()));
}

Future<List<dynamic>> fetchMembers() async {
  http.Response response = await http.get(
    Uri.parse('http://127.0.0.1:8080/members'),
  );
  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load members');
  }
}

Future<void> addMember(String name) async {
  final response = await http.post(
    Uri.parse('http://127.0.0.1:8080/members'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'name': name}),
  );
  if (response.statusCode != 201) {
    throw Exception('Failed to add member');
  }
}

Future<void> deleteMember(int id) async {
  final response = await http.delete(
    Uri.parse('http://127.0.0.1:8080/members/$id'),
  );
  if (response.statusCode != 204) {
    throw Exception('Failed to delete member');
  }
}

class MemberApiPage extends StatefulWidget {
  const MemberApiPage({super.key});

  @override
  State<MemberApiPage> createState() => _MemberApiPageState();
}

class _MemberApiPageState extends State<MemberApiPage> {
  final controller = TextEditingController();
  late Future<List<dynamic>> future = fetchMembers();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Members')),
      body: Column(
        children: [
          Row(
            
            children: [
              Expanded(child: TextField(controller: controller)),
              ElevatedButton(
                onPressed: () async {
                  await addMember(controller.text);
                  setState(() {
                    future = fetchMembers();
                  });
                  controller.clear();
                },
                child: const Text('追加'),
              ),
            ],
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('ERROR: ${snapshot.error}'));
                }
                final members = snapshot.data!;
                return ListView.builder(
                  itemCount: members.length,
                  itemBuilder: (context, index) {
                    final member = members[index];
                    return ListTile(
                      title: Text(member['name'] as String),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await deleteMember(member['id'] as int);
                          setState(() {
                            future = fetchMembers();
                          });
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}