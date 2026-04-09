abstract class DeleteStudentState {}

class DeleteStudentInitial extends DeleteStudentState {}

class DeleteStudentLoading extends DeleteStudentState {}

class DeleteStudentSuccess extends DeleteStudentState {
  final String deletedId;
  final String message;

  DeleteStudentSuccess({
    required this.deletedId,
    this.message = "تم الحذف بنجاح",
  });
}

class DeleteStudentError extends DeleteStudentState {
  final String errorMessage;

  DeleteStudentError(this.errorMessage);
}
