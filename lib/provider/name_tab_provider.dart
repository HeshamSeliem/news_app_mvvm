import 'package:flutter/material.dart';

class NameTabProvider extends ChangeNotifier{
  int selectedIndex = 0;
   void changeIndex(int index)
   {
    selectedIndex = index;
    notifyListeners();
   }
}