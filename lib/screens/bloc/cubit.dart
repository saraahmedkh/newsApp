import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:news_app1/core/constants.dart';
import 'package:news_app1/models/sources_response.dart';
import 'package:news_app1/screens/bloc/states.dart';
import 'package:bloc/bloc.dart';

import '../../models/news_response.dart';

class HomeCubit extends Cubit<Homestates> {
  late Dio dio;

  HomeCubit() : super(HomeInitState()) {
    dio = Dio(
      BaseOptions(
        baseUrl: Constants.BASEURL,
        headers: {"x-api-key": Constants.APIKey},
      ),
    );
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        responseUrl: true,
        responseBody: true,
        requestHeader: true,
      ),
    );
  }

  List<Sources> sources = [];
  List<Articles> articles = [];
  int selectedindex = 0;

  void changeSelectedSourece(int index) {
    selectedindex = index;
    emit(OnChangeSouraces());
  }

  Future<void> getNewsData() async {
    emit(GetNewsDataLoadingState());
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/everything?sources=${sources[selectedindex].id}",
      );
      NewsResponse newsResponse = NewsResponse.fromJson(response.data);
      if(response.statusCode !=200){
        emit(GetNewsDataErrorState(newsResponse.message ?? ""));
        return;
      }
      articles = newsResponse.articles ?? [];
      emit(GetNewsDataSuccesState());
      getNewsData();
    } catch (e) {
      print(e.toString());
      emit(GetNewsDataErrorState(e.toString()
      ));
    }
  }

  Future<void> getSources(String categoryId) async {
    emit(GetSourcesLoadingState());
    try {
      Response response = await dio.get(
        "/v2/top-headlines/sources?category=$categoryId",
      );
      
      SourcesResponse sourcesResponse = SourcesResponse.fromJson(response.data);
      sources = sourcesResponse.sources ?? [];
      emit(GetSourcesSuccesState());
    } catch (e) {
      emit(GetSourcesErrorStates());
    }
  }
}
