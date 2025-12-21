

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:widget_khushi/features/loading_screen.dart';
import 'package:widget_khushi/features/onboarding_widget/onbording_1.dart';


void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoadingScreen (),
    );
  }
}

