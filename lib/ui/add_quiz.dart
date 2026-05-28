import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_cubit/cubit/quiz_cubit.dart';

class AddQuiz extends StatefulWidget{
  @override
  State<AddQuiz> createState() => _AddQuizState();
}

class _AddQuizState extends State<AddQuiz> {
  TextEditingController questionController=TextEditingController();

  TextEditingController aOptionController=TextEditingController();

  TextEditingController bOptionController=TextEditingController();

  TextEditingController cOptionController=TextEditingController();

  TextEditingController dOptionController=TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
   var correctAns;
   return Scaffold(
     appBar: AppBar(title: Text("ADD QUIZS"),),

     body: Column(
       mainAxisAlignment: MainAxisAlignment.start,
       children: [

         TextField(
           controller: questionController,
           decoration: InputDecoration(
             hintText: "Type Question ",
             label: Text("Question"),
             focusedBorder: OutlineInputBorder(),
             enabledBorder: OutlineInputBorder(),

           ),

         ),
         SizedBox(
           height: 11,
         ),
         TextField(
           controller: aOptionController,
           decoration: InputDecoration(
             hintText: "Type Option A ",
             label: Text("Option A"),
             focusedBorder: OutlineInputBorder(),
             enabledBorder: OutlineInputBorder(),

           ),

         ),

         SizedBox(
           height: 11,
         ),
         TextField(
           controller: bOptionController,
           decoration: InputDecoration(
             hintText: "Type Option B ",
             label: Text("Option B"),
             focusedBorder: OutlineInputBorder(),
             enabledBorder: OutlineInputBorder(),

           ),

         ),
         SizedBox(
           height: 11,
         ),
         TextField(
           controller: cOptionController,
           decoration: InputDecoration(
             hintText: "Type Option C ",
             label: Text("Option C"),
             focusedBorder: OutlineInputBorder(),
             enabledBorder: OutlineInputBorder(),

           ),

         ),
         SizedBox(
           height: 11,
         ),
         TextField(
           controller: dOptionController,
           decoration: InputDecoration(
             hintText: "Type Option D ",
             label: Text("Option D"),
             focusedBorder: OutlineInputBorder(),
             enabledBorder: OutlineInputBorder(),

           ),

         ),

         SizedBox(
           height: 19,
         ),
         DropdownButtonFormField<String>(
           value: correctAns,  // 🔹 Ensure it is in the items list
           decoration: InputDecoration(
             labelText: "Correct Answer",
             border: OutlineInputBorder(),
           ),
           items: [
             DropdownMenuItem(value: "A", child: Text("Option A")),
             DropdownMenuItem(value: "B", child: Text("Option B")),
             DropdownMenuItem(value: "C", child: Text("Option C")),
             DropdownMenuItem(value: "D", child: Text("Option D")),
           ],
           onChanged: (value) {
             setState(() {
               correctAns = value;  // ✅ Ensure value is in list
             });

           },
         ),

         ElevatedButton(onPressed: (){

           context.read<QuizCubit>().addQuiz(
               qQuestion: questionController.text,
               qOptionA: aOptionController.text,
               qOptionB: bOptionController.text,
               qOptionC: cOptionController.text,
               qOptionD: dOptionController.text,
             qCorrectAns: correctAns,


           );

         }, child: Text("Add")),
       ],
     ),

   );
  }
}