
import 'package:flutter/material.dart';

Widget ChatTitle(String imgUrl,String userName,String msg,String date,bool seen){
  return InkWell(
    onTap: () {
      
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(backgroundImage: NetworkImage(imgUrl),
          radius: 30.0
          ,),
          SizedBox(
            width: 8,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        userName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),)),
                    Text(date),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Expanded(child: Text(userName)),
                    if(seen)
                    Icon(
                      Icons.check_circle,
                      size: 18.0,
                      color: Colors.green,
                      ),
                    if(!seen)
                    Icon(
                      Icons.check_circle_outline,
                      size: 18.0,
                      color: Colors.grey,
                      ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    ),
  );
}