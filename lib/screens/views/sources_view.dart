import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/cubit.dart';
import '../bloc/states.dart';
import '../news_screen.dart';

class SourcesView extends StatelessWidget {
  String categoryId;
   SourcesView({super.key,required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) =>
          HomeCubit()..getSources(categoryId), // I take an object from homecubit.
      child: BlocBuilder<HomeCubit, Homestates>(
        builder: (context, state) {
          var bloc = BlocProvider.of<HomeCubit>(context);
          return Column(
            children: [
              DefaultTabController(
                initialIndex: bloc.selectedindex,
                length: bloc.sources.length,
                child: TabBar(
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  onTap: (index) {
                    bloc.changeSelectedSourece(index);
                  },
                  dividerColor: Colors.transparent,
                  tabs: bloc.sources
                      .map((e) => Tab(child: Text(e.name ?? '')))
                      .toList(),
                ),
              ),
              Expanded(child: NewsScreen()),
            ],
          );
        },
      ),
    );
  }
}
