import 'package:get/get.dart';

class NoteappController extends GetxController{
  RxList noteList=[].obs;

  void addnote(String title,String subtitle,String description,String date){
    noteList.add({'title':title,'subtitle':subtitle,
    'description':description,'date':date});
    print(noteList);
  }
  void deleteNote(int index){
    noteList.removeAt(index);
  }
}