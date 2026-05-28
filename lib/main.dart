import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_cubit/cubit/quiz_cubit.dart';
import 'package:quiz_cubit/db/dbHelper.dart';
import 'package:quiz_cubit/ui/add_quiz.dart';
import 'db/quiz_model.dart';
import 'quiz_screen.dart';

void main() {
  runApp(BlocProvider(
    create: (context) => QuizCubit(dbHelper: DbHelper.getInstance()),
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AddQuiz(),
    );
  }
}
