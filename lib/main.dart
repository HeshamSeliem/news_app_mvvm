import 'package:flutter/material.dart';
import 'package:news_app2/provider/change_appBar_provider.dart';
import 'package:news_app2/provider/name_tab_provider.dart';
import 'package:news_app2/ui/home/category_details/category_details.dart';
import 'package:news_app2/ui/home/home_screen.dart';
import 'package:news_app2/utils/app_theme.dart';
import 'package:provider/provider.dart';
// create mvvm branch
void main() {
  runApp(
    
     MultiProvider
     ( providers: [
      ChangeNotifierProvider(
    create: (context) => NameTabProvider(),
      ),
      ChangeNotifierProvider(
    create: (context) => ChangeAppbarProvider(),
     )],
     
      child: const MyApp())
    );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName : (context) => HomeScreen(),
       // CategoryDetails.routeName : (context) => CategoryDetails(),
      },
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
