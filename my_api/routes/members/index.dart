import 'dart:io';

import 'package:dart_frog/dart_frog.dart';

final members = [
  {'id': 1, 'name': 'John Doe'},
  {'id': 2, 'name': 'Jane Smith'},
  {'id': 3, 'name': 'Alice Johnson'},
  {'id': 4, 'name': 'Bob Brown'},
];

Future<Response> onRequest(RequestContext context) async {
  final method = context.request.method;

  if (method == HttpMethod.get) {
    return Response.json(body: members);
  }

  if (method == HttpMethod.post) {
    final body = await context.request.json() as Map<String, dynamic>;
    final name = body['name'] as String;
    members.add({'id': members.length + 1, 'name': name});
    return Response.json(body: members.last, statusCode: HttpStatus.created);
  }
  return Response(statusCode: HttpStatus.methodNotAllowed);
}
