import 'package:flutter/material.dart';

class MessageItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String lastMessage;
  final String time;
  
   MessageItem({required this.imageUrl,
   required this.name,required this.lastMessage,
   required this.time,super.key});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          CircleAvatar(
            child: Image.network(
              imageUrl),
          ),
          SizedBox(width: 100),
          Column(
            children: [
              Row(
                children: [
                  Text(name),
                  SizedBox(width: 30,),
                  Text(
                    time,
                    style: TextStyle(color: Colors.grey),),
                ],
              ),
              Text(lastMessage),
            ],
          ),
          Spacer(),
           Icon(Icons.arrow_forward_ios,size: 15,color: Colors.grey,),
        ],
      ),
    );
  }
}