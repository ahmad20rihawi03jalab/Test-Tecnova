abstract class PostStudentState {}

class PostStudentInitial extends PostStudentState {}

class PostStudentLoading extends PostStudentState {}

class PostStudentSuccess extends PostStudentState {
  final String message;
  PostStudentSuccess({this.message = "تمت إضافة الطالب بنجاح ✅"});
}

class PostStudentError extends PostStudentState {
  final String errorMessage;

  PostStudentError(this.errorMessage);
}
