import 'package:dio/dio.dart';

import '../models/articles_response.dart';

class ApiManager{

  String baseUrl = "newsapi.org";
  String apiKey = "b03c26c33bb4450da637164736a30a50";

  Future<ArticlesResponse> getAllNews()async{
    Dio dio = Dio();
    Uri uri= Uri.https(baseUrl,"v2/everything",{
      "q":"bitcoin"
    });
    var response = await dio.getUri(uri,
        options: Options(headers: {"X-Api-Key":apiKey})
    );
    ArticlesResponse articlesResponse = ArticlesResponse.fromJson(response.data);
    return articlesResponse;
}
}