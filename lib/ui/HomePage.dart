import 'package:flutter/material.dart';
import 'package:simp/services/simp_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final service = SimpService();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  void loadData()async{
    await service.loadData();
    setState(() {});
  }

  void like(int id) {
    service.likeTweet(id);
    setState(() {});
  }

  void delete(int id) {
    service.deleteTweets(id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tweets = service.getTweets();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Tweets"),
        ),
        body: ListView.builder(
          itemCount: tweets.length,
          itemBuilder: (_, index) {
            final tweet = tweets[index];
            return Text(tweet.contenido);
          }
        )
      )
    );
  }
}