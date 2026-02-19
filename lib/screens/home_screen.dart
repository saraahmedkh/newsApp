import 'package:flutter/material.dart';
import 'package:news_app1/models/categories_models.dart';
import 'package:news_app1/screens/bloc/cubit.dart';
import 'package:news_app1/screens/bloc/states.dart';
import 'package:news_app1/screens/news_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app1/screens/views/categories_view.dart';
import 'package:news_app1/screens/views/drawer_view.dart';
import 'package:news_app1/screens/views/sources_view.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HomeScreen";

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerView(Onclick: OnDrawerCLicked),
      appBar: AppBar(centerTitle: true, title: Text(selectedCategory==null ?"Home": selectedCategory!.label)),
      body: selectedCategory == null
          ? CategoriesView(Onclick: Onclick)
          : SourcesView(categoryId: selectedCategory!.id),
    );
  }

  CategoryModels? selectedCategory = null;

  void OnDrawerCLicked() {
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {});
  }

  void Onclick(CategoryModels category) {
    selectedCategory = category;
    setState(() {});
  }
}
