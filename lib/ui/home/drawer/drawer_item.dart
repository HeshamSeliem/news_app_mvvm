import 'package:flutter/material.dart';

class DrawerItem extends StatelessWidget {
   DrawerItem({super.key,required this.img , required this.title});
  String img;
  String title;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Row(
          children: [
            SizedBox(height: height *.03,
            width: width * .2,
              child: Image.asset(img)),
             SizedBox(width: width * .1,),
             Text(title ,
             style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 30,
             color: Theme.of(context).colorScheme.surface
             ),)
          ],
        );
  }
}