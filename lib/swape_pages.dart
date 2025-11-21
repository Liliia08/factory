import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wordfactory2/login_page.dart';

class SwapePages extends StatefulWidget {
  const SwapePages({super.key});

  @override
  State<SwapePages> createState() => _SwapePages();
}

class _SwapePages extends State<SwapePages> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentpage=0; //

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  
  void _goToNextPage(){
    if (_currentpage<2){
      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
    }
    else {
      _NavigateToLoginScreen();
    }
  }

  void _NavigateToLoginScreen(){
    Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
          controller: _pageController,
          onPageChanged: (int pageIndex) {
            setState(() {
              _currentpage=pageIndex;
            });
            print('Page changed to: $pageIndex');
            // Perform actions based on page change
          },
          children: <Widget>[
            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 144,),
                    Image.asset('assets/images/img.png'),
                    SizedBox(height: 16,),
                    Text(
                      'Learn anytime \n and anywhere',
                      style: TextStyle(
                        fontSize: 24,
                        color: Color(0xFF3C3A36),
                        fontFamily: 'Rubik-Bold',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8,),
                    Text('Quarantine is the perfect time to spend your \n day learning something new, from anywhere!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6D6D78),
                        fontFamily: 'Rubik',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30,),
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: 3,
                      effect: const ExpandingDotsEffect(
                          activeDotColor: Color(0xFF65AAEA),
                          dotHeight: 6,
                          dotWidth: 6,
                          dotColor: Color(0xFFD5D4D4)
                      ),
                    ),
                    SizedBox(height: 76.5 ,),

                  ],
                ),
              ),
            ),

            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 144,),
                    Image.asset('assets/images/img_1.png'),
                    SizedBox(height: 16,),
                    Text(
                      'Find a course \n for you',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        color: Color(0xFF3C3A36),
                        fontFamily: 'Rubik-Bold',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8,),
                    Text('Quarantine is the perfect time to spend your \n day learning something new, from anywhere!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6D6D78),
                        fontFamily: 'Rubik',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30,),
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: 3,
                      effect: const ExpandingDotsEffect(
                          activeDotColor: Color(0xFF65AAEA),
                          dotHeight: 6,
                          dotWidth: 6,
                          dotColor: Color(0xFFD5D4D4)
                      ),
                    ),
                    SizedBox(height: 76.5 ,),

                  ],
                ),
              ),
            ),


            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 144,),
                    Image.asset('assets/images/img_2.png'),
                    SizedBox(height: 16,),
                    Text(
                      'Improve your skills',
                      style: TextStyle(
                        fontSize: 24,
                        color: Color(0xFF3C3A36),
                        fontFamily: 'Rubik-Bold',
                        fontWeight: FontWeight.w500,),

                    ),
                    SizedBox(height: 8,),
                    Text('Quarantine is the perfect time to spend your \n day learning something new, from anywhere!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6D6D78),
                        fontFamily: 'Rubik',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30 ,),
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: 3,
                      effect: const ExpandingDotsEffect(
                          activeDotColor: Color(0xFF65AAEA),
                          dotHeight: 6,
                          dotWidth: 6,
                          dotColor: Color(0xFFD5D4D4)
                      ),
                    ),
                    SizedBox(height: 76.5 ,),

                  ],
                ),
              ),
            ),
          ],
        ),
          Positioned(
            bottom:50,
            right:32,
            left:32,
            child:ElevatedButton(
              child: Text(_currentpage < 2 ? 'Next' : 'Let\'s start' ,style: TextStyle(fontSize:16,fontWeight: FontWeight.w500,fontFamily: 'Rubik',color:Colors.white ),),
              onPressed: () {
                _goToNextPage();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFE3562A), // Background color of the button
                minimumSize: Size(311,56),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          Positioned(
              top:30,
              left:330,
              right:16,
              child: TextButton(
              onPressed:(){
                _NavigateToLoginScreen();
              },
              child: Text('Skip',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,fontFamily: 'Rubik', color: Color(0xFF78746D))
              )

            )
          )
        ]
      )
      );
  }
}
