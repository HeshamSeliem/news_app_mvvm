import 'package:flutter/material.dart';
import 'package:news_app2/models/source_model.dart';
import 'package:news_app2/provider/name_tab_provider.dart';
import 'package:news_app2/ui/home/category_details/source_name_widget.dart';
import 'package:news_app2/ui/home/news/news_builder_widget.dart';
import 'package:news_app2/utils/app_colors.dart';
import 'package:news_app2/utils/app_styles.dart';
import 'package:provider/provider.dart';

class SourceTabWidget extends StatelessWidget {
   SourceTabWidget({super.key,required this.sourceList});
 List<SourceModel> sourceList = [];
  @override
  Widget build(BuildContext context) {
    var changeIndexProvider = Provider.of<NameTabProvider>(context);
    //changeIndexProvider.selectedIndex = 0;
    return DefaultTabController(
      initialIndex: 0,
      length: sourceList.length,
       child: Padding(
         padding: const EdgeInsets.symmetric(vertical: 50),
         child: Column(
           children: [
             TabBar(
              indicatorColor: AppColors.whiteColor,
              dividerColor: AppColors.transperntColor,
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              onTap: (index)
              {
                changeIndexProvider.changeIndex(index);
              },
              tabs: sourceList.map((source){
              return SourceNameWidget(
                source: source,
                isSelected: changeIndexProvider.selectedIndex == sourceList.indexOf(source),
                );
             }).toList()
             ),
             // news widget
             
             Expanded(
              
              child: NewsBuilderWidget(sourceModel: sourceList[changeIndexProvider.selectedIndex]))
           ],
         ),
       )
       );
  }
}