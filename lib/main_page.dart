import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wordfactory2/data/dto/word.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:wordfactory2/data/dto/word_def.dart';
import 'package:wordfactory2/repositories/api/words.dart';

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  late WebViewController controller;
  late Future<Word_def> futureWord;
  final TextEditingController _searchcontroller = TextEditingController();

  //!!!!!!!флаттер
  // Future<Word_def> fetchWord() async {
  //   final response = await http.get(
  //     Uri.parse('https://api.dictionaryapi.dev/api/v2/entries/en/key'),
  //   );
  //
  //   return Word_def.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  // }

  //чат
  List<Word>? wordData;

  void fetchData() async {
    try {
      final result = await Words().getWordList(_searchcontroller.text);
      setState(() {
        wordData = result;
      });

      // Проверка в терминале
      if (result.isNotEmpty) {
        print('Слово: ${result[0].word}');
        print('Транскрипция: ${result[0].phonetic}');
      }
    } catch (e) {
      print('Ошибка: $e');
    }
  }

  void _NavigateToSearchScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MainPage()),
    );
  }

  @override
  void initState() {
    super.initState();
    //флаттер
    //     futureWord = fetchWord();
    //     print(futureWord);

    //сайт
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onHttpError: (HttpResponseError error) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse('https://skyeng.ru/'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(
        index: _currentIndex,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(top: 60),
            child: Center(
              //флаттер
              // child: FutureBuilder<Word_def>(
              //   future: futureWord,
              //   builder: (context, snapshot) {
              //     if (snapshot.hasData) {
              //       return Text(snapshot.data!.word.first.word);
              //     } else if (snapshot.hasError) {
              //       return Text('${snapshot.error}');
              //     }
              //
              //     // By default, show a loading spinner.
              //     return const CircularProgressIndicator();
              //   },
              // ),
              child: Column(
                children: [
                  //видео
                  //ElevatedButton(onPressed: fetchData, child: Text("a")),
                  //чат
                  // if (wordData != null && wordData!.isNotEmpty)
                  //   Column(
                  //     children: [
                  //       Text('Слово: ${wordData![0].word}'),
                  //       Text('Транскрипция: ${wordData![0].phonetic}'),
                  //       Text(
                  //         'Часть речи: ${wordData![0].meanings[0]
                  //             .partOfSpeech}',
                  //       ),
                  //       Text(
                  //         'Значение: ${wordData![0].meanings[0].definitions[0]
                  //             .definition}',
                  //       ),
                  //       Text(
                  //         'Пример: ${wordData![0].meanings[0].definitions[0]
                  //             .example}',
                  //       ),
                  //     ],
                  //   ),
                  Container(
                    height: 56,
                    width: 380,
                    child: Padding(
                      padding: EdgeInsets.only(left: 3, right: 3),
                      child: TextField(
                        controller: _searchcontroller,
                        textAlign: TextAlign.left,
                        onSubmitted: (value) {
                          if (value.isNotEmpty) {
                            fetchData();
                          }
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Color(0xFFBEBAB3)),
                          ),
                          suffix: GestureDetector(
                            onTap: fetchData,
                            child: Image.asset(
                              'assets/images/search.png',
                              height: 24,
                              width: 24,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  if (wordData == null || wordData!.isEmpty)
                    Column(
                      children: [
                        SizedBox(height: 95),
                        Image.asset(
                          'assets/images/no_word.png',
                          height: 253,
                          width: 375,
                        ),
                        SizedBox(height: 32),
                        Text(
                          'No word',
                          style: TextStyle(
                            fontSize: 24,
                            fontFamily: 'Rubik-Bold',
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF3C3A36),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Input something to find it in dictionary',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Rubik',
                            color: Color(0xFF78746D),
                          ),
                        ),
                      ],
                    )
                  else
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 30),
                          Row(
                            children: [
                              Text(
                                '${wordData![0].word}',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Rubik-Bold',
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(width: 16, height: 25),
                              Text(
                                '${wordData![0].phonetic}',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'Rubik',
                                  color: Color(0xFFE3562A),
                                ),
                              ),
                              SizedBox(width: 16, height: 24),
                              Image.asset(
                                'assets/icon/img_3.png',
                                height: 22.13,
                                width: 25.33,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(height: 16),
                              Text(
                                "Part of Speech:",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Rubik-Bold',
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(width: 16, height: 22.87),
                              Text(
                                "${wordData![0].meanings[0].partOfSpeech}",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Rubik',
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),

                          Text(
                            'Meanings:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Rubik-Bold',
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 11),

                          Container(
                            width: double.infinity,
                            alignment: Alignment.center,
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: Color(0xFFBEBAB3),
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${wordData![0].meanings[0].definitions[0].definition}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Rubik',
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Text(
                                      'Example: ',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: 'Rubik',
                                        color: Colors.blue,
                                      ),
                                    ),
                                    Text(
                                      '${wordData![0].meanings[0].definitions[0].example}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: 'Rubik',
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 370),
                          Center(
                            child: ElevatedButton(
                              onPressed: () {},
                              child: const Text(
                                'Add to Dictionary',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontFamily: 'Rubik',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFE3562A),
                                minimumSize: Size(309, 56),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 15,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          Center(child: Text('')),
          WebViewWidget(controller: controller),
        ],
      ),

      bottomNavigationBar: Container(
        height: 98,
        width: 375,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(16),
            topLeft: Radius.circular(16),
          ),
        ),

        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFFE3562A),
          selectedLabelStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: 'Rubik',
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: 'Rubik',
          ),
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/images/dict.png',
                height: 24,
                width: 24,
              ),
              activeIcon: Image.asset(
                'assets/images/dict2.png',
                height: 24,
                width: 24,
              ),
              label: 'Dictionary',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/images/train.png',
                height: 24,
                width: 24,
              ),
              label: 'Training',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/images/video.png',
                height: 24,
                width: 24,
              ),
              activeIcon: Image.asset(
                'assets/images/video2.png',
                height: 24,
                width: 24,
              ),
              label: 'Video',
            ),
          ],
        ),
      ),
    );
  }
}
