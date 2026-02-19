import 'package:dio/dio.dart';
import 'package:news_app1/core/constants.dart';
import 'package:news_app1/models/news_response.dart';
import 'package:news_app1/models/sources_response.dart';

class ApiManager {
  static Dio dio = Dio();

  // static Future<SourcesResponse> getsources() {
  //
  // }

  static Future<NewsResponse> getNewsData(String sourceId) async {
    Response response = await dio.get(
      "${Constants.BASEURL}/v2/everything?apiKey=${Constants.APIKey}&sources=$sourceId",
    );
    NewsResponse newsResponse = NewsResponse.fromJson(response.data);
    return newsResponse;
  }
}
