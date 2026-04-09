import '../../Data/StudentModel.dart';

abstract class PutStudentState {}

class PutStudentInitial extends PutStudentState {}

class PutStudentLoading extends PutStudentState {}

class PutStudentSuccess extends PutStudentState {
  final String message;
  final StudentModel? updatedStudent;

  PutStudentSuccess({
    this.message = "تم تحديث البيانات بنجاح",
    this.updatedStudent,
  });
}

class PutStudentError extends PutStudentState {
  final String errorMessage;

  PutStudentError(this.errorMessage);
}
