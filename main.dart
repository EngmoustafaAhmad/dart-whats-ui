import 'package:flutter/material.dart';
import 'package:whats_ui/custome/chat.dart';
import 'package:whats_ui/custome/storybtn.dart';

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
      home: Whatsapp(),

    );
  }
}

class Whatsapp extends StatefulWidget {
  const Whatsapp({super.key});

  @override
  State<Whatsapp> createState() => _WhatsappState();
}

class _WhatsappState extends State<Whatsapp> {
  Color mainColor=Color(0xff177767);
  List<String> imageUrl=[
    "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
    "https://images.pexels.com/photos/2379004/pexels-photo-2379004.jpeg",
    "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg",
    "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg",
    "https://images.pexels.com/photos/91227/pexels-photo-91227.jpeg",
    "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg",
    "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg",
    "https://images.pexels.com/photos/1130626/pexels-photo-1130626.jpeg",
    "https://images.pexels.com/photos/733872/pexels-photo-733872.jpeg",
    "https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      appBar: AppBar(
        title: Text(
          "WhatsApp Clone",
          style: TextStyle(
            color: Colors.white
          )),
        elevation: 0.0,
        backgroundColor: mainColor,
        actions: [
          IconButton(
          onPressed: (){},
          icon: Icon(Icons.search,color: Colors.white,)
          ),
          IconButton(
          onPressed: (){},
          icon: Icon(Icons.more_horiz,color: Colors.white,)
          ),
        ],

      ),
      body: Column(
        children: [
          //let's create the Story time line container
          Container(
            height: 105.0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 8.0),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  //let's create a custom widget for our story button
                  storyButton(imageUrl[0], "mariam"),
                  storyButton(imageUrl[1], "Ahmed"),
                  storyButton(imageUrl[2], "mary"),
                  storyButton(imageUrl[3], "Ali"),
                  storyButton(imageUrl[4], "Youssef"),
                  storyButton(imageUrl[5], "fadi"),
                ],
              ),
            ),
          ),
          //create chat timeline
          Expanded(child: 
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(40)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 12.0,right: 12.0,top: 10),
              child: ListView(
                children: [
                  ChatTitle(imageUrl[0], "userName", "msg", "6 AM",true),
                  ChatTitle(imageUrl[1], "userName", "msg", "7pm",false),
                  ChatTitle(imageUrl[2], "userName", "msg", "date",false),
                  ChatTitle(imageUrl[3], "userName", "msg", "date",true),
                  ChatTitle(imageUrl[4], "userName", "msg", "yesterday",false),
                  ChatTitle(imageUrl[5], "userName", "msg", "date",true),
                  ChatTitle(imageUrl[0], "userName", "msg", "date",false),
                  ChatTitle(imageUrl[2], "userName", "msg", "date",true),
                  ChatTitle(imageUrl[3], "userName", "msg", "thur 3 AM",false),
                  
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}