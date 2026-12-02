import 'dart:io';

import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  final members = [
    {'id': 1, 'name': 'John Doe'},
    {'id': 2, 'name': 'Jane Smith'},
    {'id': 3, 'name': 'Alice Johnson'},
    {'id': 4, 'name': 'Bob Brown'},
  ];

  if (context.request.method == HttpMethod.get) {
    return Response.json(body: members);
  }
  return Response(statusCode: HttpStatus.methodNotAllowed);
}
