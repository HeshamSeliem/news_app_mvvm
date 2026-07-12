import 'package:flutter/material.dart';
import 'package:news_app2/models/category_model.dart';
import 'package:news_app2/provider/change_appBar_provider.dart';
import 'package:news_app2/utils/app_colors.dart';
import 'package:provider/provider.dart';

class InitialPage extends StatelessWidget {
   InitialPage({super.key, required this.onViewAllTap});
   Function onViewAllTap;
   var categoriesList = CategoryModel.getCategoriesList();
  @override
  Widget build(BuildContext context) {
    var changeIndexProvider = Provider.of<ChangeAppbarProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.symmetric(
        horizontal: width * .02,
        vertical: height * .02
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Good Morning\n Here is Some News For You",
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontSize: 24),
          ),
          SizedBox(height: height * .02,),
          Expanded(child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(height: height * .02,),
            itemBuilder: (context, index) {
              return Stack(
                alignment: (index % 2 == 0 ) 
                ? AlignmentGeometry.bottomRight
                : AlignmentGeometry.bottomLeft,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: Image.asset(categoriesList[index].imgPath),
              ),
               // view all
               Padding(
                 padding: const EdgeInsets.all(12.0),
                 child: InkWell(
                  onTap: ()
                  {
                    onViewAllTap(categoriesList[index]);
                     changeIndexProvider.changeIndex(index);
                  },
                   child: Container(
                    //padding: EdgeInsets.all(2),
                    height: height * .06,
                    width: width * .4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(70),
                      color: AppColors.greyColor
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Text("View All",style: Theme.of(context).textTheme.headlineLarge,),
                        ),
                        Spacer(),
                        SizedBox(
                          height: double.infinity,
                          child: CircleAvatar(
                            radius: width * .07,
                            backgroundColor: Theme.of(context).primaryColor,
                            child: Icon(Icons.arrow_forward_ios_outlined,
                            color: Theme.of(context).colorScheme.surface,),
                            ),
                        ),
                        
                      ],
                    ),
                   ),
                 ),
               )

            ],
          );
            },
            itemCount: categoriesList.length,
            )
            )
      
        ],
      ),
    );
  }
}