import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:simp/model/user.dart';
import 'package:simp/model/tweet.dart';
import 'package:simp/model/comment.dart';
import 'package:simp/model/trend.dart';
import 'package:simp/model/message.dart';

class SimpService {
  List<User> users = [];
  List<Tweet> tweets = [];
  List<Comment> comments = [];
  List<Trend> trends = [];
  List<Message> messages = [];
  bool Loaded = false;

  Future<void> loadData() async {
    final response = await rootBundle.loadString('assets/data/simp_data.json');
    final data = jsonDecode(response);

    users = (data['usuarios'] as List).map((user) => User(id: user['id'], username: user['username'], nombre: user['nombre'], avatar: user['avatar'])).toList();
    tweets = (data['tweets'] as List).map((tweet) => Tweet(id: tweet['id'], userId: tweet['user_id'], contenido: tweet['contenido'], likes: tweet['likes'])).toList();
    comments = (data['comentarios'] as List).map((comment) => Comment(id: comment['id'], tweetId: comment['tweet_id'], userId: comment['user_id'], contenido: comment['contenido'])).toList();
    trends = (data['tendencias'] as List).map((trend) => Trend(id: trend['id'], hashtag: trend['hashtag'], cantidad: trend['cantidad'])).toList();
    messages = (data['mensajes'] as List).map((message) => Message(id: message['id'], de: message['de'], para: message['para'], contenido: message['contenido'], leido: message['leido'])).toList();
    Loaded = true;
  }
  List<Tweet> getTweets() => tweets;
  User getUser(int id){
    return users.firstWhere((element) => element.id == id);
  }
  List<Comment> getCommentsbyTweet(int tweetId) {
    return comments.where((element) => element.tweetId == tweetId).toList();
  }

  void addTweet(String contenido) {
    tweets.add(Tweet(
      id: tweets.isEmpty ? 1 : tweets.last.id + 1,
      userId: 1,
      contenido: contenido,
      likes: [],
    ));
  }

  void updateTweets(int idTweet, String nuevoContenido) {
    final index=tweets.indexWhere((element) => element.id == idTweet);

    if (index != -1) {
      tweets[index].contenido = nuevoContenido;
    }
  }

  void deleteTweets(int idTweets) {
    tweets.removeWhere((element) => element.id == idTweets);
  }

  void likeTweet(int idTweets) {
    final tweet = tweets.firstWhere((element) => element.id == idTweets);
    if(!tweet.likes.contains(1)){
      tweet.likes.add(1);
    }
  }
}