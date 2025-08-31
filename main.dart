import 'package:flutter/material.dart';
import 'package:widget_flutter/ColumnRow.dart';
import 'package:widget_flutter/ColumnWidget.dart';
import 'package:widget_flutter/DateTimePickersWidget.dart';
import 'package:widget_flutter/DialogWidget.dart';
import 'package:widget_flutter/ScaffoldWidget.dart';
import 'package:widget_flutter/cupertino.dart';
import 'package:widget_flutter/image_widget.dart';
import 'package:widget_flutter/teks_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData( 
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Columnrow()
    );
  }
}

