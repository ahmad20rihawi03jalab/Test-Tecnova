import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_tecnova/Feature/HomePage/Bloc/GetStudentsCupit/GetStudentCubit.dart';
import '../../Data/Services/PostStudentService.dart';
import '../../Data/StudentModel.dart';
import 'PostStudentState.dart';

class PostStudentCubit extends Cubit<PostStudentState> {
  final PostStudentService _postStudentService;
  final GetStudentCubit _getStudentCubit;

  PostStudentCubit(this._postStudentService, this._getStudentCubit)
    : super(PostStudentInitial());

  Future<void> addNewStudent(String name, String major, String email) async {
    emit(PostStudentLoading());
    try {
      final newStudent = StudentModel(
        name: name,
        major: major,
        id: "",
        email: email,
      );

      final studentFromServer = await _postStudentService.addStudent(
        newStudent,
      );

      _getStudentCubit.updateUI(student: studentFromServer, action: 'add');

      emit(PostStudentSuccess());
    } catch (e) {
      emit(PostStudentError(e.toString()));
    }
  }

  void resetState() {
    emit(PostStudentInitial());
  }
}
