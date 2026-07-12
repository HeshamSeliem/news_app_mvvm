import 'package:news_app2/utils/Asset_manager.dart';

class CategoryModel {
  String id;
  String name;
  String imgPath;
   
   CategoryModel({
    required this.id,
    required this.imgPath,
    required this.name
   }); 
   //business entertainment general health science sports technology
     
     static List<CategoryModel> getCategoriesList(){
       return [
        CategoryModel(id: "general", imgPath: AssetManager.generalDark, name: "General"),
        CategoryModel(id: "business", imgPath: AssetManager.bussinesDark, name: "Businees"),
        CategoryModel(id: "sports", imgPath: AssetManager.sportDark, name: "Sports"),
        CategoryModel(id: "technology", imgPath: AssetManager.techDark, name: "Technology"),
        CategoryModel(id: "entertainment", imgPath: AssetManager.interDark, name: "Entertainment"),
        CategoryModel(id: "health", imgPath: AssetManager.healthDark, name: "Health"),
        CategoryModel(id: "science", imgPath: AssetManager.sciDark, name: "Science"),
       ];
       
     }
}