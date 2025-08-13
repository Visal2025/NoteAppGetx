import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:noteapp_getx/noteapp_controller.dart';

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  TextEditingController titlecontroller=TextEditingController();
  TextEditingController subtitlecontroller=TextEditingController();
  TextEditingController descriptioncontroller=TextEditingController();
  TextEditingController datecontroller=TextEditingController();

  final NoteappController n=Get.put(NoteappController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Note App"),backgroundColor: Colors.blue),
      body: Obx(()=> n.noteList.isEmpty?Center(child: Text("No notes added!"))
      :Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
        crossAxisSpacing: 10,mainAxisSpacing: 10,

        ), 
        itemCount: n.noteList.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        n.noteList[index]['title'],
                        style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),
                      ),
                      Spacer(),
                  IconButton(onPressed: (){
                    n.deleteNote(index);
                  }, icon: Icon(Icons.delete,color:Colors.red,)),
                    ],
                  ),
                  Text(
                        n.noteList[index]['subtitle'],
                        style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                      ),
                      Text(
                        n.noteList[index]['description'],
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        n.noteList[index]['date'],
                        style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                      ),
                  ],
              ),
            ),
          );
        }
   
        ),
      ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (BuildContext context){
          return Container(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  
                  TextField(
                    controller: titlecontroller,
                    decoration: InputDecoration(labelText:"Title",border:  OutlineInputBorder())),
                  
                  SizedBox(height: 15),
                    TextField(
                      controller: subtitlecontroller,
                      decoration: InputDecoration(labelText:"Subtitle",border:  OutlineInputBorder())),
                      SizedBox(height: 15),
                      TextField(
                        controller: descriptioncontroller,
                        decoration: InputDecoration(labelText:"Description",border:  OutlineInputBorder())),
                        SizedBox(height: 15),
                        TextField(
                          controller: datecontroller,
                          decoration: InputDecoration(labelText:"Date",border:  OutlineInputBorder())),
                          SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(onPressed: (){
                              if(titlecontroller.text.isNotEmpty&&subtitlecontroller.text.isNotEmpty
                              &&descriptioncontroller.text.isNotEmpty&&datecontroller.text.isNotEmpty){
                                n.addnote(titlecontroller.text, subtitlecontroller.text, 
                                descriptioncontroller.text, datecontroller.text);
                              }
                              titlecontroller.clear();
                              subtitlecontroller.clear();
                              descriptioncontroller.clear();
                              datecontroller.clear();
                              Navigator.pop(context);
                            }, child: Text("Add")),
                              SizedBox(width: 10),
                            ElevatedButton(onPressed: (){
                              Navigator.pop(context);
                            }, child: Text("Cancel")),
                          ],
                        ),
                ],
              ),
            ),
          );
        }
        );
      },child: Text("+")),

    );
  }
}