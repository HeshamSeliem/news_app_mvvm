import 'package:flutter/material.dart';
import 'package:news_app2/api/api_manager.dart';
import 'package:news_app2/models/category_model.dart';
import 'package:news_app2/models/source_model.dart';
import 'package:news_app2/ui/home/category_details/source_tab_widget.dart';

class CategoryDetails extends StatefulWidget {
   CategoryDetails({super.key,required this.category});
  static const String routeName = "category-details";
 CategoryModel category;
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse?>(
      future: ApiManager.getSources(widget.category.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: Colors.blue));
        } else if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(snapshot.error.toString()),
                ElevatedButton(onPressed: () {
                  ApiManager.getSources(widget.category.id);
                  setState(() {
                    
                  });
                }, child: Text("ok")),
              ],
            ),
          );
        } // server called back eather data or error
        if (snapshot.data!.status != "ok") {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(snapshot.data!.message ?? "some thing went wrong from me"),
              ElevatedButton(onPressed: () {
                ApiManager.getSources(widget.category.id);
                setState(() {
                  
                });
              }, child: Text("Try again")),
            ],
          );
        }
        // return data
        var sourceList = snapshot.data!.sources ?? [];
        return SourceTabWidget(sourceList: sourceList);

      },
    );
  }
}
