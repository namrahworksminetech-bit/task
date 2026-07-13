import 'package:dio/dio.dart';
import 'user_model.dart';

class UserService {
  final Dio _dio = Dio();
  static const _url = 'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> fetchUsers() async {
    final res = await _dio.get(_url);
    final data = res.data as List;
    return data
        .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
