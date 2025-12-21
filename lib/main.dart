//
// import 'package:flutter/material.dart';
// import 'package:widget_khushi/features/loading_screen.dart'; // লোডিং স্ক্রিন ইম্পোর্ট
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home:   (),
//     );
//   }
// }








import 'package:flutter/material.dart';
import 'package:widget_khushi/features/loading_screen.dart'; // তোমার LoadingScreen path

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoadingScreen(), // LoadingScreen automatically call হবে
    );
  }
}
