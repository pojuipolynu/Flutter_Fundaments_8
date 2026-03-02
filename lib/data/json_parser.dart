import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:bluesky/data/comment_model.dart';

Future<CommentModel> fetchComment(http.Client client) async {
  final response = await client.get(
    Uri.parse('https://jsonplaceholder.typicode.com/comments/10'),
    headers: {
      'User-Agent': 'PostmanRuntime/7.26.8',
      'Accept': 'application/json',
    },
  );

  return compute(parseComment, response.body);
}

CommentModel parseComment(String responseBody) {
  final Map<String, dynamic> parsed = jsonDecode(responseBody);
  return CommentModel.fromJson(parsed);
}
