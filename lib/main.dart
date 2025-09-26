import 'package:flutter/material.dart';
import 'package:widgets_catalog/widget_catalog_app.dart';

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
      title: 'widget catalog',
      home: WidgetCatalogApp(),
    );
  }
}
