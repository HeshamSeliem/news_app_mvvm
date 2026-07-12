import 'package:flutter/material.dart';
import 'package:news_app2/api/api_manager.dart';
import 'package:news_app2/models/source_model.dart';

class SourceDetailsViewModel extends ChangeNotifier{
  // holds data
  //handel logic
  List<SourceModel>? sourceList;
  String? errorMessege;
  void getSources(String categoryId)
  async{
    sourceList = null;
    errorMessege = null;
    notifyListeners();
    // hsndle the error from me like internet interrept
   try{
    var response =await ApiManager.getSources(categoryId);
   if(response?.status == "error")
   {    // on error
        errorMessege = response!.message;
   }
   else
   {
     //on success
      sourceList = response!.sources;
   }
   }catch(e){
    errorMessege = e.toString();
   }
   notifyListeners();
  }
}