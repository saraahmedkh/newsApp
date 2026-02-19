import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:news_app1/screens/home_screen.dart';

import 'core/observer.dart';

void main() {
  runApp(const MyApp());
  Bloc.observer = MyBlocObserver();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.routeName,
      routes: {HomeScreen.routeName: (context) =>  HomeScreen()},
    );
  }
}
