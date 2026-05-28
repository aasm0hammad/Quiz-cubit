import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_cubit/cubit/quiz_state.dart';
import 'package:quiz_cubit/db/dbHelper.dart';
import 'package:quiz_cubit/db/quiz_model.dart';

class QuizCubit extends Cubit<QuizState>{

  DbHelper dbHelper;
  QuizCubit({required this.dbHelper}): super(QuizState(mQuiz: []));


  addQuiz({
    String qCategory='',
    required String qQuestion,
    required String qOptionA,
    required String qOptionB,
    required String qOptionC,
    required String qOptionD,
    required String qCorrectAns,

  })async{

    bool check=await dbHelper.addQuestion(QuizModel(
        qCategory: qCategory,
        qQuestion: qQuestion,
        qOptionA: qOptionA,
        qOptionB: qOptionB,
        qOptionC: qOptionC,
        qOptionD: qOptionD,
        qCorrectAns: qCorrectAns));



  }



}