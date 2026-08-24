import 'dart:convert';

import 'package:bloc_project/services/parallel_apis/models/parallel_model.dart';
import 'package:dio/dio.dart';

class ParallelRepo {
  Dio dio = Dio();
  Future<List<ParallelModel>> getData() async {
    final resp = await dio.get("https://jsonplaceholder.typicode.com/posts/");
    // ParallelModel model = ParallelModel.fromJson(resp.data);
    final List<dynamic> rawList = jsonDecode(resp.data);

    // 2. Map each dynamic item in the list to your ParallelModel instance
    return rawList
        .map((item) => ParallelModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
