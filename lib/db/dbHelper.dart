import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quiz_cubit/db/quiz_model.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();

  static DbHelper getInstance() => DbHelper._();

  Database? _db;

  getDB()async{
    _db??=await openDB();

    return _db;

  }

  static String TABLE_QUESTIONS="question";
  static String COLUMN_QUIZ_ID="id";
  static String COLUMN_QUIZ_CATEGORY="category";
  static String COLUMN_QUIZ_QUESTION="questions";
  static String COLUMN_QUIZ_OPTIONA="option1";
  static String COLUMN_QUIZ_OPTIONB="option2";
  static String COLUMN_QUIZ_OPTIONC="option3";
  static String COLUMN_QUIZ_OPTIOND="option4";
  static String COLUMN_QUIZ_CORRECT="correct_answer";

  Future<Database> openDB() async {
    Directory aapDocDir = await getApplicationDocumentsDirectory();

    String dbpath = join(aapDocDir.path, "quiz.db");

    return openDatabase(dbpath, version: 1, onCreate: (db, version) {
      db.execute(
          '''create table $TABLE_QUESTIONS  (
          $COLUMN_QUIZ_ID INTEGER PRIMARY KEY AUTOINCREMENT,
          $COLUMN_QUIZ_CATEGORY TEXT,
          $COLUMN_QUIZ_QUESTION TEXT,
          $COLUMN_QUIZ_OPTIONA TEXT,
          $COLUMN_QUIZ_OPTIONB TEXT,
          $COLUMN_QUIZ_OPTIONC TEXT,
          $COLUMN_QUIZ_OPTIOND TEXT,
          $COLUMN_QUIZ_CORRECT TEXT )''');
    });
  }

  Future<bool>addQuestion(QuizModel q)async{

    Database db=await getDB();
    int rowEffected= await db.insert("question", q.toMap());
    return rowEffected>0;
  }

  Future<List<Map<String,dynamic>>> fetchAllQ() async{
    Database db= await getDB();

    return await db.query(TABLE_QUESTIONS);


  }
}
