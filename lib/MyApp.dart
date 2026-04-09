import 'package:flutter/material.dart';
import 'Feature/HomePage/Bloc/PostStudentsCupit/PostStudentCubit.dart';
import 'Feature/HomePage/Bloc/PutStudentsCupit/PutStudentCubit.dart';
import 'Feature/HomePage/Data/Services/DeleteStudentService.dart';
import 'Feature/HomePage/Data/Services/PostStudentService.dart';
import 'Feature/HomePage/Data/Services/PutStudentService.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Feature/HomePage/Data/Services/GetStudentService.dart'; // تأكد من المسار
import 'Feature/HomePage/Bloc/GetStudentsCupit/GetStudentCubit.dart';
import 'Feature/HomePage/Bloc/DeleteStudentsCupit/DeleteStudentCubit.dart';
import 'Feature/HomePage/HomePage.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => GetStudentCubit(GetStudentService()),
          ),

          BlocProvider(
            create: (context) => DeleteStudentCubit(
              DeleteStudentService(),
              context.read<GetStudentCubit>(),
            ),
          ),

          BlocProvider(
            create: (context) => PutStudentCubit(
              PutStudentService(),
              context.read<GetStudentCubit>(),
            ),
          ),

          BlocProvider<PostStudentCubit>(
            create: (context) => PostStudentCubit(
              PostStudentService(),
              context.read<GetStudentCubit>(),
            ),
          ),
        ],
        child: const HomePage(),
      ),
    );
  }
}
