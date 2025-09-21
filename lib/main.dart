import 'package:flutter/material.dart';
import 'ui/home_screen.dart';


void main() {
runApp(TravelGenieApp());
}


class TravelGenieApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Travel Genie',
theme: ThemeData(primarySwatch: Colors.indigo),
home: HomeScreen(),
debugShowCheckedModeBanner: false,
);
}
}