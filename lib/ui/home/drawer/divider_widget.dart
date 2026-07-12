import 'package:flutter/material.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var hight = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Padding(
          padding:  EdgeInsets.symmetric(vertical: hight * .02 ),
          child: Divider(
            color: Theme.of(context).colorScheme.surface,
            thickness: 2,
            endIndent: width * .1,
            indent: width*.1,
          ),
        );
  }
}