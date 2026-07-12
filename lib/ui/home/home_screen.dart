import 'package:flutter/material.dart';
import 'package:news_app2/models/category_model.dart';
import 'package:news_app2/provider/change_appBar_provider.dart';
import 'package:news_app2/ui/home/category_details/category_details.dart';
import 'package:news_app2/ui/home/drawer/drawe_widget.dart';
import 'package:news_app2/ui/home/welcome_page/initial_page.dart';
import 'package:news_app2/utils/app_colors.dart';
import 'package:news_app2/utils/app_styles.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});
 static const String routeName = "/";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var changeIndexProvider = Provider.of<ChangeAppbarProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCategory == null 
        ? "Home"
        : changeIndexProvider.categories[changeIndexProvider.selectedIndex].id
        ,style: Theme.of(context).textTheme.labelLarge,
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: AppColors.darkColor,
        child: DrawerWidget(
          onHomeTapClick: (){
            selectedCategory = null;
            setState(() {
              Navigator.pop(context);
            });
          },
        ),
      ),
      body: selectedCategory == null 
      ? InitialPage(onViewAllTap: onViewAllTap,)
      : CategoryDetails(category: selectedCategory!,),
    );
  }

  CategoryModel? selectedCategory;

  void onViewAllTap(CategoryModel newSelectedCategory)
   {
     selectedCategory = newSelectedCategory;
     setState(() {
       
     });
   }
}