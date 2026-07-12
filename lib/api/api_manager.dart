import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app2/api/api_constants.dart';
import 'package:news_app2/api/api_endpoints.dart';
import 'package:news_app2/models/news_model.dart';
import 'package:news_app2/models/source_model.dart';

//https://newsapi.org/v2/top-headlines/sources?apiKey=93e0fe7b7a35497c86be4eb9608dbddb
class ApiManager {
  static Future<SourcesResponse?> getSources(String categoryId) async {
    Uri url = Uri.https(
      ApiConstants.baseUrl,
       ApiEndpoints.endPoint, {
      "apiKey": ApiConstants.apiKey,
      "category" : categoryId
    });
    try {
      var response = await http.get(url);
      var bodyString = response.body; // string
      // string => json => object
      var json = jsonDecode(bodyString); // takes string and returns json
      return SourcesResponse.fromJson(json); // returns object
    } catch (e) {
      throw e;
    }
  }
//https://newsapi.org/v2/everything?q=bitcoin&apiKey=93e0fe7b7a35497c86be4eb9608dbddb
 static Future<NewsResponse> getNewsById(String sourceId)
 async{
   Uri url = Uri.https(
    ApiConstants.baseUrl,
    ApiEndpoints.newsEndPoint,
    {
      "apiKey" : ApiConstants.apiKey,
      "sources" : sourceId
    }
   );
   try{
    var response =await http.get(url);
   var responseBody = response.body;
   var json = jsonDecode(responseBody);
   return NewsResponse.fromJson(json);
   } catch(e)
   {
    throw e;
   }
 }
}
