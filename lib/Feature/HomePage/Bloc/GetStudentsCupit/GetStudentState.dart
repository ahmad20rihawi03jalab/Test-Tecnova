import '../../Data/StudentModel.dart';

abstract class GetStudentState {}

class GetStudentInitial extends GetStudentState {}

class GetStudentLoadingState extends GetStudentState {}

class GetStudentLoadedState extends GetStudentState {
  final List<StudentModel> students;

  GetStudentLoadedState({required this.students});
}

class GetStudentErrorState extends GetStudentState {
  final String errorMessage;

  GetStudentErrorState(this.errorMessage);
}
