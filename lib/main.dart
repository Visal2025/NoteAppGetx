import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:noteapp_getx/note_screen.dart';

void main() {
  runApp(GetMaterialApp(
    home: NoteScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

