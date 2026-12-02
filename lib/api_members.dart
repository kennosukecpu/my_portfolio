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

class MemberApiPage extends StatelessWidget {
  const MemberApiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Members')),
      body: FutureBuilder<List<dynamic>>(future: fetchMembers(),builder:context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No members found.'));
        } else {
          List<dynamic> members = snapshot.data!;
          return ListView.builder(
            itemCount: members.length,
            itemBuilder: (context, snapshot) {
              if(snapshot.connectionState == ConnectionState.waiting) {
                return const Text('Loading...');
            }
            if(snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
            }
            final members = snapshot.data!;
            return Text('間違っています。');
          ); 
            },
          );
        }
      }
    );
  }
}
