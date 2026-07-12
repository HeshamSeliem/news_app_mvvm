import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news_app2/api/api_manager.dart';
import 'package:news_app2/models/category_model.dart';
import 'package:news_app2/models/source_model.dart';
import 'package:news_app2/ui/home/category_details/source_details_view_model.dart';
import 'package:news_app2/ui/home/category_details/source_tab_widget.dart';
import 'package:provider/provider.dart';

class SourceDetails extends StatefulWidget {
  SourceDetails({super.key, required this.category});
  static const String routeName = "category-details";
  CategoryModel category;
  @override
  State<SourceDetails> createState() => _SourceDetailsState();
}

class _SourceDetailsState extends State<SourceDetails> {
  
  SourceDetailsViewModel viewModel = SourceDetailsViewModel();
  @override
  void initState() {
    viewModel.getSources(widget.category.id);
    
  }
  @override
  
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Consumer<SourceDetailsViewModel>(
        builder: (context, value, child) {
          if (viewModel.errorMessege != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(viewModel.errorMessege!,style: Theme.of(context).textTheme.headlineLarge,),
                  ElevatedButton(
                    onPressed: () {
                     viewModel.getSources(widget.category.id);
                    },
                    child: Text("ok"),
                  ),
                ],
              ),
            );
          } else if (viewModel.sourceList == null) {
            return Center(child: CircularProgressIndicator(color: Colors.blue));
          } else {
            return SourceTabWidget(sourceList: viewModel.sourceList!);
          }
        },
      ),
    );
  }
}



// FutureBuilder<SourcesResponse?>(
      //   future: ApiManager.getSources(widget.category.id),
      //   builder: (context, snapshot) {
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return Center(child: CircularProgressIndicator(color: Colors.blue));
      //     } else if (snapshot.hasError) {
      //       return Center(
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.center,
      //           children: [
      //             Text(snapshot.error.toString()),
      //             ElevatedButton(onPressed: () {
      //               ApiManager.getSources(widget.category.id);
      //               setState(() {
                      
      //               });
      //             }, child: Text("ok")),
      //           ],
      //         ),
      //       );
      //     } // server called back eather data or error
      //     if (snapshot.data!.status != "ok") {
      //       return Column(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text(snapshot.data!.message ?? "some thing went wrong from me"),
      //           ElevatedButton(onPressed: () {
      //             ApiManager.getSources(widget.category.id);
      //             setState(() {
                    
      //             });
      //           }, child: Text("Try again")),
      //         ],
      //       );
      //     }
      //     // return data
      //     var sourceList = snapshot.data!.sources ?? [];
      //     return SourceTabWidget(sourceList: sourceList);
      
      //   },
      // ),