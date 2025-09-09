import 'package:flutter/material.dart';
import 'package:to_do_list/todo_ui_screen.dart';

void main (){
  runApp(const MyApp());

}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
@override
  Widget build(BuildContext context) {
    // TODO: implement build
    return const MaterialApp(home: TodoAppUI());
  }
}