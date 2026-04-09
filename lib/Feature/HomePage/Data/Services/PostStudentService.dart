import 'dart:convert';
import 'package:http/http.dart' as http;
import '../StudentModel.dart';

class PostStudentService {
  final String _baseUrl =
      "https://69d6ab051c120e733cce7b82.mockapi.io/Student/api/Id";

  Future<StudentModel> addStudent(StudentModel student) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(student.toJson()),
      );

      if (response.statusCode == 201) {
        return StudentModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("فشل في إضافة الطالب");
      }
    } catch (e) {
      throw Exception("خطأ في عملية الإضافة: $e");
    }
  }
}
