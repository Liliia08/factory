import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:wordfactory2/data/dto/word.dart';



class Words{
  Future<List<Word>> getWordList(String word) async {
    final response= await Dio().get('https://api.dictionaryapi.dev/api/v2/entries/en/$word');

    final data = response.data as List<dynamic>;
    final wordList=data.map((json)=> Word.fromJson(json as Map<String,dynamic>)).toList();
    debugPrint('Полученное слово: ${wordList[0].word}');
    return wordList;
  }
}


// class Words{
//   Future<void> getWordList() async {
//     final response= await Dio().get('https://api.dictionaryapi.dev/api/v2/entries/en/key');
//     debugPrint(response.toString());
//
//   }
// }