import 'dart:io';

import 'package:dart_frog/dart_frog.dart';

import 'index.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  if (context.request.method == HttpMethod.delete) {
    members.removeWhere((m) => m['id'] == int.parse(id));
    return Response(statusCode: HttpStatus.noContent);
  }
  return Response(statusCode: HttpStatus.methodNotAllowed);
}
