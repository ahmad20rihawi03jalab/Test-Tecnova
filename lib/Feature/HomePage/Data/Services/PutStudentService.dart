import 'dart:convert';
import 'package:http/http.dart' as http;
import '../StudentModel.dart';

class PutStudentService {
  Future<StudentModel> updateStudent(StudentModel student) async {
    final String url =
        "https://69d6ab051c120e733cce7b82.mockapi.io/Student/api/Id/${student.id}";

    final response = await http.put(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "Name": student.name,
        "Major": student.major,
        "Email": student.email,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return StudentModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        "فشل التعديل كود ${response.statusCode}: ${response.body}",
      );
    }
  }
}
