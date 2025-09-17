import 'package:facebook/Story.dart';
import 'package:facebook/post_widget.dart';
import 'package:facebook/story_widget.dart';
import 'package:flutter/material.dart';
import 'package:simple_icons/simple_icons.dart';

class HomeScreen extends StatelessWidget {
  List<Story> stories = [
    Story(
      profileImage: "assets/image/messi1.png",
      storyImage: "assets/image/yamal_photo.png",
    ),
    Story(
      profileImage: "assets/image/messi1.png",
      storyImage: "assets/image/yamal_photo.png",
    ),
    Story(
      profileImage: "assets/image/messi1.png",
      storyImage: "assets/image/yamal_photo.png",
    ),
  ];

  HomeScreen() {
    for (int i = 0; i < 10; i++) {
      stories.add(
        Story(
          profileImage: "assets/image/messi1.png",
          storyImage: "assets/image/yamal_photo.png",
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 6,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Image.asset("assets/image/facebook.png", height: 20),
          actions: [
            IconButton(icon: Icon(Icons.add_circle), onPressed: () {}),
            IconButton(icon: Icon(Icons.search_rounded), onPressed: () {}),
            IconButton(icon: Icon(SimpleIcons.messenger), onPressed: () {}),
          ],
          bottom: TabBar(
            tabs: <Widget>[
              Tab(icon: Image.asset('assets/image/home.png')),
              Tab(icon: Image.asset('assets/image/video.png')),
              Tab(icon: Image.asset('assets/image/store.png')),
              Tab(icon: Image.asset('assets/image/profile.png')),
              Tab(icon: Image.asset('assets/image/notification.png')),
              Tab(
                icon: CircleAvatar(
                  backgroundImage: AssetImage('assets/image/messi2.png'),
                  radius: 20,
                ),
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: CircleAvatar(
                        backgroundImage: AssetImage("assets/image/messi2.png"),
                        radius: 20,
                      ),
                    ),
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintStyle: TextStyle(
                            fontSize: 16,
                            color: Color(0xff898F9C),
                          ),
                          hintText: "What's in your mind?",
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          suffixIcon: Icon(
                            Icons.photo_library_sharp,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(color: Colors.grey, thickness: 1),

                // قصص
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    itemCount: stories.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding:  EdgeInsets.only(right: 8),
                          child: Column(
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                alignment: Alignment.bottomCenter,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      "assets/image/messi2.png",
                                      width: 110,
                                      height: 170,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: -20,
                                    child: CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.white,
                                      child: CircleAvatar(
                                        radius: 18,
                                        backgroundColor: Color(0xff1877F2),
                                        child: Icon(Icons.add, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 28),
                              Text("Create a Story", style: TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        );
                      } else {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: StoryWidget(story: stories[index -1]),
                        );
                      }
                    },
                  ),
                ),

                Divider(color: Colors.grey, thickness: 1),

                PostWidget(),
                PostWidget(),
                PostWidget(),
                PostWidget(),
                PostWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}