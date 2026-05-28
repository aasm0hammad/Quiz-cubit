import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_cubit/db/quiz_model.dart';

class QuizState {

  List<QuizModel>  mQuiz;
  QuizState({required this.mQuiz})  ;
}