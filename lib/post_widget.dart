import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage("assets/image/blue_route.png"),
              ),
              title: Text("Route",
                style: TextStyle(
                    fontWeight: FontWeight.bold
                ),),
              subtitle: Row(
                children: [
                  Text("8h"),
                  SizedBox(width: 4,),
                  Icon(Icons.public,size: 15,),

                ],
              ),
              trailing: Icon(Icons.more_horiz),
            ),
            Image.asset("assets/image/routeImage.png"),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
              child: Row(
                children: [
                  ImageIcon(AssetImage("assets/image/heart-2.png")),
                  SizedBox(width: 6,),
                  ImageIcon(AssetImage("assets/image/Chat_Dots.png")),
                  SizedBox(width: 6,),
                  ImageIcon(AssetImage("assets/image/Paper_Plane.png")),
                  Spacer(),
                  ImageIcon(AssetImage("assets/image/Bookmark.png")),
                ],
              ),
            ),
          ],
        ),
        Divider(
          color: Colors.grey,
          thickness: 1,
        ),
      ],
    );
  }
}