import 'dart:convert';
import 'package:http/http.dart' as http;
import '../StudentModel.dart';

class DeleteStudentService {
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

  Future<void> deleteStudent(String id) async {
    final response = await http.delete(Uri.parse("$_baseUrl/$id"));

    if (response.statusCode != 200) {
      throw Exception("فشل في حذف الطالب");
    }
  }

  Future<void> updateStudent(String id, StudentModel student) async {
    final response = await http.put(
      Uri.parse("$_baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(student.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("فشل في تحديث البيانات");
    }
  }
}
