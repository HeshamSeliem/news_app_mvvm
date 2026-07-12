import 'package:flutter/material.dart';
import 'package:news_app2/api/api_manager.dart';
import 'package:news_app2/models/news_model.dart';
import 'package:news_app2/models/source_model.dart';
import 'package:news_app2/ui/home/news/newsItem.dart';
import 'package:news_app2/utils/app_colors.dart';

class NewsBuilderWidget extends StatefulWidget {
   NewsBuilderWidget({super.key,required this.sourceModel});
 SourceModel sourceModel;

  @override
  State<NewsBuilderWidget> createState() => _NewsBuilderWidgetState();
}

class _NewsBuilderWidgetState extends State<NewsBuilderWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse>(
      future: ApiManager.getNewsById(widget.sourceModel.id ?? ""), 
      builder: (context, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting)
        {
         return Center(child: CircularProgressIndicator(color: AppColors.blueColor,));
        }
        else if(snapshot.hasError)
        {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(snapshot.error.toString()),
                ElevatedButton(onPressed: () {
                  ApiManager.getNewsById(widget.sourceModel.id ?? "");
                  setState(() {
                    
                  });
                }, child: Text("ok")),
              ],
            ),
          );
        }
        if (!snapshot.hasData) {
        return  Center(
          child: Center(child: Text("No Data",style: Theme.of(context).textTheme.headlineLarge,)),
            );
           }
        if(snapshot.data!.status != "ok")
        {
         return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(snapshot.data!.message ?? "some thing went wrong from me",),
              ElevatedButton(onPressed: () {
                ApiManager.getNewsById(widget.sourceModel.id ?? "");
                setState(() {
                  
                });
              }, child: Text("Try again")),
            ],
          ); 
        }
        // return data
        var newsList = snapshot.data!.articles ?? [];
        return ListView.builder(
          itemBuilder: (context, index) => Newsitem(news: newsList[index]),
          
          itemCount: newsList.length,
          );
      },
      );
  }
}