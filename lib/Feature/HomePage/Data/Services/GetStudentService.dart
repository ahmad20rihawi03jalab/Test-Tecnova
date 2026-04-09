import 'dart:convert';
import 'package:http/http.dart' as http;
import '../StudentModel.dart';

class GetStudentService {
  final String _baseUrl =
      "https://69d6ab051c120e733cce7b82.mockapi.io/Student/api/Id";

  Future<List<StudentModel>> getAllStudents() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        List<StudentModel> students = body
            .map((dynamic item) => StudentModel.fromJson(item))
            .toList();
        return students;
      } else {
        throw Exception("فشل في تحميل البيانات: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("حدث خطأ أثناء الاتصال بالسيرفر: $e");
    }
  }
}
