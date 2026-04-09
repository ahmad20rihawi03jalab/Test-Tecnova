import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Data/Services/PutStudentService.dart';
import '../../Data/StudentModel.dart';
import '../GetStudentsCupit/GetStudentCubit.dart';
import 'PutStudentState.dart';

class PutStudentCubit extends Cubit<PutStudentState> {
  final PutStudentService _putService;
  final GetStudentCubit _getStudentCubit;

  PutStudentCubit(this._putService, this._getStudentCubit)
    : super(PutStudentInitial());

  Future<void> updateStudent(StudentModel student) async {
    emit(PutStudentLoading());

    try {
      final updatedFromServer = await _putService.updateStudent(student);

      _getStudentCubit.updateUI(student: updatedFromServer, action: 'update');

      emit(PutStudentSuccess(message: "تم التعديل بنجاح"));
    } catch (e) {
      emit(PutStudentError(e.toString()));
    }
  }
}
