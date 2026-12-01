import 'package:bookly/core/utils/styles.dart';
import 'package:flutter/material.dart';

class CustomErrorWidget extends StatelessWidget {
  const new({super.key, required this.errMsg});

  final String errMsg;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        errMsg,
        style: Styles.titleStyle16,
        textAlign: TextAlign.center,
      ),
    );
  }
}
