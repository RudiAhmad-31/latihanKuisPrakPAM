import 'package:flutter/material.dart';
import 'package:navigation_p4/data/game_store_data.dart';
import 'package:navigation_p4/pages/profile_page.dart';
import 'package:navigation_p4/pages/login_page.dart';
import 'package:navigation_p4/pages/detail_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page"),
      automaticallyImplyLeading: false,
      actions: [
      IconButton(onPressed: (){
        Navigator.pushAndRemoveUntil(
          context, 
          MaterialPageRoute(builder: (context){
            return ProfilePage();
          }), 
          (route) => false);
      }, icon: Icon(Icons.person),),
      IconButton(onPressed: (){
        Navigator.pushAndRemoveUntil(
          context, 
          MaterialPageRoute(builder: (context){
            return LoginPage();
          }), 
          (route) => false
        );
      }, icon: Icon(Icons.logout_outlined, color: Colors.red,))],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Halo $username"),
            Expanded(child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16),
              itemBuilder: (context, index){
                return _gameStore(context, index);
              },
              itemCount: gameList.length,))
            ],
        ),
      ),
    );
  }
  Widget _gameStore(BuildContext context, int index){
  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailPage(game: gameList[index]),
        ),
      );
    },
    child: Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.cyan,
        border: Border.all(width: 2),
      ),
      child: Column(
        children: [
          Image.network(
            gameList[index].imageUrls[0],
            width: 100,
            height: 100,
          ),
          Text(gameList[index].name,
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,),
          Text("Review : ${gameList[index].reviewAverage}"),
        ],
      ),
    ),
  );
  }
}