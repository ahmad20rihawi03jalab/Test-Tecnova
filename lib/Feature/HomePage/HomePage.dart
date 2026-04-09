import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Bloc/DeleteStudentsCupit/DeleteStudentCubit.dart';
import 'Bloc/GetStudentsCupit/GetStudentCubit.dart';
import 'Bloc/GetStudentsCupit/GetStudentState.dart';
import 'Bloc/PostStudentsCupit/PostStudentCubit.dart';
import 'Bloc/PutStudentsCupit/PutStudentCubit.dart';
import 'Data/StudentModel.dart';
import 'Widgets/StudentCard.dart';
import 'Widgets/TextFieldStudent.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<GetStudentCubit>().fetchAllStudents();
  }

  void _showAddDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController majorController = TextEditingController();
    final TextEditingController emailController = TextEditingController();

    final postCubit = context.read<PostStudentCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: postCubit,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("إضافة طالب جديد", textAlign: TextAlign.center),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFieldStudent(
                  controller: nameController,
                  label: "اسم الطالب",
                  icon: Icons.person,
                ),
                TextFieldStudent(
                  controller: emailController,
                  label: "البريد الإلكتروني",
                  icon: Icons.email,
                ),
                TextFieldStudent(
                  controller: majorController,
                  label: "التخصص",
                  icon: Icons.school,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("إلغاء", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 3, 110, 197),
              ),
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    majorController.text.isNotEmpty) {
                  postCubit.addNewStudent(
                    nameController.text,
                    majorController.text,
                    emailController.text,
                  );
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text("إضافة", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 3, 110, 197),
        title: const Text('Home Page'),
        centerTitle: true,
      ),
      body: BlocBuilder<GetStudentCubit, GetStudentState>(
        builder: (context, state) {
          if (state is GetStudentLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is GetStudentLoadedState) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 2),
              itemCount: state.students.length,
              itemBuilder: (context, index) {
                final student = state.students[index];

                return StudentCard(
                  student: student,
                  onEdit: () {
                    final nameController = TextEditingController(
                      text: student.name,
                    );
                    final majorController = TextEditingController(
                      text: student.major,
                    );
                    final emailController = TextEditingController(
                      text: student.email,
                    );

                    final formKey = GlobalKey<FormState>();

                    showDialog(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: const Text("تعديل بيانات الطالب"),
                        content: Form(
                          key: formKey,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextFieldStudent(
                                  controller: nameController,
                                  label: "الاسم",
                                  icon: Icons.person,
                                ),
                                TextFieldStudent(
                                  controller: emailController,
                                  label: "البريد الإلكتروني",
                                  icon: Icons.email,
                                ),
                                TextFieldStudent(
                                  controller: majorController,
                                  label: "التخصص",
                                  icon: Icons.school,
                                ),
                              ],
                            ),
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: const Text("إلغاء"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                final updatedStudent = StudentModel(
                                  id: student.id,
                                  name: nameController.text,
                                  major: majorController.text,
                                  email: emailController.text,
                                );

                                context.read<PutStudentCubit>().updateStudent(
                                  updatedStudent,
                                );
                                Navigator.pop(context);
                              }
                            },
                            child: const Text("حفظ"),
                          ),
                        ],
                      ),
                    );
                  },
                  onDelete: () {
                    showDialog(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: const Text("تأكيد الحذف"),
                        content: Text("هل أنت متأكد من حذف ${student.name}؟"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: const Text("إلغاء"),
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<DeleteStudentCubit>().deleteStudent(
                                student.id,
                              );
                              Navigator.pop(dialogContext);
                            },
                            child: const Text(
                              "حذف",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          }

          if (state is GetStudentErrorState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 60),
                  const SizedBox(height: 16),
                  Text(
                    state.errorMessage,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 176, 17, 5),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<GetStudentCubit>().fetchAllStudents(),
                    child: const Text("إعادة المحاولة"),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text("لا توجد بيانات لعرضها"));
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        shape: const CircleBorder(),
        backgroundColor: Color.fromARGB(255, 3, 110, 197),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
