import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:news_app1/core/api_manager.dart';
import 'package:news_app1/models/news_response.dart';
import 'package:news_app1/screens/bloc/cubit.dart';
import 'package:news_app1/screens/bloc/states.dart';

class NewsScreen extends StatelessWidget {

  NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit,Homestates>(
      listener:(context, state) {
        if(state is GetNewsDataLoadingState){
          context.loaderOverlay.show();
        }else{
          context.loaderOverlay.hide();
        }
        if (state is GetNewsDataLoadingState) {
          showDialog(context: context, builder: (context) {
            return Center(child: CircularProgressIndicator());
          },);
        }
      },
      builder: (context, state) {
        var bloc = BlocProvider.of<HomeCubit>(context);

        if (state is GetNewsDataErrorState) {
          return Center(child: Text("Somethin went wrong"));
        }
        return ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 12),
          itemCount: bloc.articles.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.all(8),
              padding: EdgeInsetsGeometry.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                spacing: 4,
                children: [
                  CachedNetworkImage(
                    imageUrl:  bloc.articles[index].urlToImage ?? '',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                    errorWidget: (context,url,error)=> Center(child: Icon(Icons.error)),
                  ),
                  Text(
                    bloc.articles[index].title ?? "",
                    maxLines: 1,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    bloc.articles[index].description ?? "",
                    maxLines: 2,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          bloc.articles[index].author ?? "",
                          maxLines: 1,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          bloc.articles[index].publishedAt?.substring(0, 10) ??
                              "",
                          maxLines: 1,
                          textAlign: TextAlign.end,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      });
  }
}
