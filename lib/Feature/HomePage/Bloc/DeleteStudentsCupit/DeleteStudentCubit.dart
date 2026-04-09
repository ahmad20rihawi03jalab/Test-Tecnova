import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Data/Services/DeleteStudentService.dart';
import '../GetStudentsCupit/GetStudentCubit.dart'; // تأكد من صحة مسار الـ GetStudentCubit الأصلي
import 'DeleteStudentState.dart';

class DeleteStudentCubit extends Cubit<DeleteStudentState> {
  final DeleteStudentService _deleteService;
  final GetStudentCubit _getStudentCubit;

  DeleteStudentCubit(this._deleteService, this._getStudentCubit)
    : super(DeleteStudentInitial());

  Future<void> deleteStudent(String id) async {
    try {
      emit(DeleteStudentLoading());

      await _deleteService.deleteStudent(id);

      _getStudentCubit.updateUI(id: id, action: 'delete');

      emit(DeleteStudentSuccess(message: "تم حذف الطالب بنجاح", deletedId: id));
    } catch (e) {
      emit(DeleteStudentError("حدث خطأ أثناء الحذف: ${e.toString()}"));
    }
  }

  void reset() => emit(DeleteStudentInitial());
}
