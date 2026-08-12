import 'package:flutter/material.dart';
// import 'package:my_app/counter/presentation/counter_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Login_page/bloc/login_bloc.dart';
import 'Login_page/screens/login_screen.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:(context)=>LoginBloc(),
      child:MaterialApp(
      debugShowCheckedModeBanner: false,
      title:'LoginApp',
      theme:ThemeData(primarySwatch:Colors.blue,),
      home: const LoginScreen(),
      ),
    );
  }
}