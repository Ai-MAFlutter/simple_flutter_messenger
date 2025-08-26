import 'package:flutter/material.dart';
import 'package:simple_messages/message_item.dart';

class HomepageMessnger extends StatelessWidget {
   HomepageMessnger({super.key});
  List<Map<String,String>>users = [
    {
      "name":"laurent",
      "image":"https://cdn-icons-png.flaticon.com/512/5556/5556468.png",
      "lastMessage":"How about meeting tomorrow?",
      "time":"20:18"

    },
    {
      "name": "Tracy",
      "image": "https://static.vecteezy.com/system/resources/previews/001/993/889/non_2x/beautiful-latin-woman-avatar-character-icon-free-vector.jpg",
      "lastMessage": "I love that idea, it's great!",
      "time": "19:22",
    },
    {
      "name": "Claire",
      "image":  "https://static.vecteezy.com/system/resources/previews/002/002/403/non_2x/man-with-beard-avatar-character-isolated-icon-free-vector.jpg",
      "lastMessage": "I wasn't aware of that. Let me check",
      "time": "14:34",
    },
    {
      "name": "Joe",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKb5B_aLbXOpeHLmqaP8jOqMOfwVal7TXQsQ&s",
      "lastMessage": "Flutter just release 1.0 officially. Should I go for it?",
      "time": "11:05",
    },
    {
      "name": "Mark",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgqzvk-lor0vXrkHFBlJuhwRK7ToP7IThYlQ&s",
      "lastMessage": "It totally makes sense to get some extra day-off.",
      "time": "09:46",
    },
    {
      "name": "Williams",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHCZuslFbn42wwA9qw6ywBERhtpr_yOFy3Cw&s",
      "lastMessage": "It has been re-scheduled to next Saturday 7.30pm",
      "time": "08:15",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("messages"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
       itemCount: users.length,
       itemBuilder: (context, index) =>  MessageItem(
        imageUrl: users[index]["image"]!,
        name:users[index]["name"]!,
        lastMessage:users[index]["lastMessage"]!,
        time:users[index]["time"]!,
        
       ),
      
       shrinkWrap: true,
      ),
    );
  }
}