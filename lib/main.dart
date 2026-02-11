import 'package:flutter/material.dart';
import 'package:youtubehomefeed/Pages/HomePage.dart';

void main(){
  runApp(HomeFeed());
}

class HomeFeed extends StatelessWidget {
  const HomeFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: YoutubeHomeFeed(),
    );
  }
}

class YoutubeHomeFeed extends StatefulWidget {
  const YoutubeHomeFeed({super.key});

  @override
  State<YoutubeHomeFeed> createState() => _YoutubeHomeFeedState();
}

class _YoutubeHomeFeedState extends State<YoutubeHomeFeed> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    Text('Index 1: Business', ),
    Text('Index 2: School', ),
    Text('Index 2: School', ),
    Text('Index 2: School', ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
          items: [
        BottomNavigationBarItem(
            backgroundColor: Colors.black,
            icon: Icon(Icons.home, color: Colors.red,), label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.green,), label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.purple,), label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.blue,), label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.yellow,), label: "home"),
      ],
        onTap: _onItemTapped,
        currentIndex: _selectedIndex,
      ),
    );
  }
}
