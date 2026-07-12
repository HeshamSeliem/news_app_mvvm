import 'package:flutter/material.dart';
import 'package:news_app2/models/source_model.dart';
import 'package:news_app2/utils/app_styles.dart';

class SourceNameWidget extends StatelessWidget {
   SourceNameWidget({super.key, required this.source,required this.isSelected});
  SourceModel source;
  bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Text(source.name ?? "not existed",
    style: isSelected ?
    Theme.of(context).textTheme.headlineLarge//AppStyles.bold20white
    :Theme.of(context).textTheme.headlineMedium //AppStyles.medium14white,
    );
  }
}