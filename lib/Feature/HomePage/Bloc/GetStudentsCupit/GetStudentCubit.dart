import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Data/Services/GetStudentService.dart'; // تأكد من المسار الصحيح للسيرفس
import '../../Data/StudentModel.dart';
import 'GetStudentState.dart';

class GetStudentCubit extends Cubit<GetStudentState> {
  final GetStudentService _getStudentService;

  GetStudentCubit(this._getStudentService) : super(GetStudentLoadingState());

  Future<void> fetchAllStudents() async {
    try {
      emit(GetStudentLoadingState());
      final students = await _getStudentService.getAllStudents();
      emit(GetStudentLoadedState(students: students));
    } catch (e) {
      emit(GetStudentErrorState(e.toString()));
    }
  }

  void updateUI({StudentModel? student, String? id, required String action}) {
    if (state is GetStudentLoadedState) {
      final currentState = state as GetStudentLoadedState;
      List<StudentModel> students = List.from(currentState.students);

      switch (action) {
        case 'add':
          if (student != null) students.add(student);
          break;

        case 'update':
          if (student != null) {
            int index = students.indexWhere((s) => s.id == student.id);
            if (index != -1) students[index] = student;
          }
          break;

        case 'delete':
          if (id != null) {
            students.removeWhere((s) => s.id == id);
          }
          break;
      }

      emit(GetStudentLoadedState(students: students));
    }
  }
}
