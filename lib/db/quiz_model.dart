import 'package:quiz_cubit/db/dbHelper.dart';

class QuizModel {
  int? qId;
  String qCategory;
  String qQuestion;
  String qOptionA;
  String qOptionB;
  String qOptionC;
  String qOptionD;
  String qCorrectAns;

  QuizModel(
      {this.qId,
      required this.qCategory,
      required this.qQuestion,
      required this.qOptionA,
      required this.qOptionB,
      required this.qOptionC,
      required this.qOptionD,
      required this.qCorrectAns});

  Map<String, dynamic> toMap() {
    return {
      DbHelper.COLUMN_QUIZ_CATEGORY: qCategory,
      DbHelper.COLUMN_QUIZ_QUESTION:qQuestion,
      DbHelper.COLUMN_QUIZ_OPTIONA:qOptionA,
      DbHelper.COLUMN_QUIZ_OPTIONB:qOptionB,
      DbHelper.COLUMN_QUIZ_OPTIONC:qOptionC,
      DbHelper.COLUMN_QUIZ_OPTIOND:qOptionD,
      DbHelper.COLUMN_QUIZ_CORRECT:qCorrectAns,

    };
  }

  factory QuizModel.forMap(Map<String, dynamic> map) {
    return QuizModel(
        qId: map[DbHelper.COLUMN_QUIZ_ID],
        qCategory: map[DbHelper.COLUMN_QUIZ_CATEGORY],
        qQuestion:  map[DbHelper.COLUMN_QUIZ_QUESTION],
        qOptionA: map[DbHelper.COLUMN_QUIZ_OPTIONA],
        qOptionB: map[DbHelper.COLUMN_QUIZ_OPTIONB],
        qOptionC:map[DbHelper.COLUMN_QUIZ_OPTIONC],
        qOptionD:map[DbHelper.COLUMN_QUIZ_OPTIOND],
        qCorrectAns: map[DbHelper.COLUMN_QUIZ_CORRECT],);
    }
}
/*
import 'package:quiz_cubit/db/dbHelper.dart';

void insertSampleQuestions() async {
 DbHelper dbHelper = DbHelper.getInstance();

  await dbHelper.addQuestion({
    'category': 'Science',
    'question_text': 'What is the chemical symbol for water?',
    'option1': 'H2O',
    'option2': 'CO2',
    'option3': 'O2',
    'option4': 'H2SO4',
    'correct_answer': 'H2O'
  });

  await dbHelper.addQuestion({
    'category': 'General Knowledge',
    'question_text': 'What is the capital of France?',
    'option1': 'Paris',
    'option2': 'London',
    'option3': 'Berlin',
    'option4': 'Dubai',
    'correct_answer': 'Paris'
  });

  print("Sample Questions Inserted!");
}
*/
