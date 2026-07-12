import 'package:flutter/material.dart';
import 'package:news_app2/models/category_model.dart';
import 'package:news_app2/utils/Asset_manager.dart';

class ChangeAppbarProvider extends ChangeNotifier{
  int selectedIndex = 0;
    List<CategoryModel> categories = [
       CategoryModel(id: "general", imgPath: AssetManager.generalDark, name: "General"),
        CategoryModel(id: "business", imgPath: AssetManager.bussinesDark, name: "Businees"),
        CategoryModel(id: "sports", imgPath: AssetManager.sportDark, name: "Sports"),
        CategoryModel(id: "technology", imgPath: AssetManager.techDark, name: "Technology"),
        CategoryModel(id: "entertainment", imgPath: AssetManager.interDark, name: "Entertainment"),
        CategoryModel(id: "health", imgPath: AssetManager.healthDark, name: "Health"),
        CategoryModel(id: "science", imgPath: AssetManager.sciDark, name: "Science"),
    ];
       
     
     void changeIndex(int index)
     {
      selectedIndex = index;
      notifyListeners();
     }
}