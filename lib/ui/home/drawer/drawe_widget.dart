import 'package:flutter/material.dart';
import 'package:news_app2/ui/home/drawer/divider_widget.dart';
import 'package:news_app2/ui/home/drawer/drawer_item.dart';
import 'package:news_app2/utils/Asset_manager.dart';

class DrawerWidget extends StatelessWidget {
   DrawerWidget({super.key,required this.onHomeTapClick});
 Function onHomeTapClick;
  @override
  Widget build(BuildContext context) {
    var hight = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.center,
          color: Theme.of(context).colorScheme.surface,
          height: hight * .3,
          width: double.infinity,
          child: Text("News App",style: Theme.of(context).textTheme.headlineLarge!.copyWith(
             color: Theme.of(context).primaryColor,
             fontSize: 30
          )),
        ), 
        SizedBox(height: hight * .02,),
        // go to home row
        InkWell(
          onTap: ()
          {
            //return to home
            onHomeTapClick();

          },
          child: DrawerItem(
            img: AssetManager.homeIcon, 
            title: "Go To Home"
            ),
        ),
          DividerWidget(),
       // select theme
       DrawerItem(
          img: AssetManager.themeIcon, 
          title: "Theme"
          ),
           Container(
            margin: EdgeInsets.symmetric(horizontal: width * .04,vertical: hight*.01),
            padding: EdgeInsets.symmetric(horizontal: width * .08,vertical: hight*.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: BoxBorder.all(
                color: Theme.of(context).colorScheme.surface
              )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Dark",style: Theme.of(context).textTheme.headlineLarge,),
                Icon(Icons.arrow_drop_down,size: 25,color: Theme.of(context).colorScheme.surface,)
              ],
            ),
           ),
           DividerWidget(),
           DrawerItem(
          img: AssetManager.themeIcon, 
          title: "Language"
          ),
           Container(
            margin: EdgeInsets.symmetric(horizontal: width * .04,vertical: hight*.01),
            padding: EdgeInsets.symmetric(horizontal: width * .08,vertical: hight*.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: BoxBorder.all(
                color: Theme.of(context).colorScheme.surface
              )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("English",style: Theme.of(context).textTheme.headlineLarge,),
                Icon(Icons.arrow_drop_down,size: 25,color: Theme.of(context).colorScheme.surface,)
              ],
            ),
           ),
           DividerWidget(),
      ],
    );
  }
}