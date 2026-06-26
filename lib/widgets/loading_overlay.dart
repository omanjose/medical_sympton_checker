
import 'package:flutter/material.dart';

import 'loading_widget.dart';

class LoadingOverlay extends StatelessWidget {
  final String? message;

  const LoadingOverlay({Key? key, this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.7),
      child: LoadingWidget(message: message),
    );
  }
}