import 'package:flutter/material.dart';
import 'package:wordfactory2/main_page.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  // void initState() {
  //   _passwordVisible = false;
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(top: 170),
        child: Center(
          child: Column(
            children: [
              Image.asset('assets/images/login.png', height: 253, width: 343),
              SizedBox(height: 16),
              Text(
                'Sign up',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Rubik-Bold',
                  color: Color(0xFF3C3A36),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Create your account',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Rubik',
                  color: Color(0xFF78746D),
                ),
              ),
              SizedBox(height: 16),
              Form(
                key: _formKey,
                child: Column(
              children:[Padding(
                padding: EdgeInsets.only(right: 16, left: 16),
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                  textAlign: TextAlign.left,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF78746D)),
                    ),
                    labelText: 'Name',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Rubik',
                      color: Color(0xFF78746D),
                    ),
                    fillColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(height:16),
              Padding(
                padding: EdgeInsets.only(right: 16, left: 16),
                child: TextFormField(
                  validator: (value1) {
                    if (value1 == null || value1.isEmpty) {
                      return 'Please enter your e-mail';
                    }
                    return null;
                  },
                  textAlign: TextAlign.left,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF78746D)),
                    ),
                    labelText: 'E-mail',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Rubik',
                      color: Color(0xFF78746D),
                    ),
                    fillColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Padding(
                padding: EdgeInsets.only(right: 16, left: 16),
                child: TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  textAlign: TextAlign.left,
                  // onSaved: (value) => ,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF78746D)),
                    ),
                    labelText: 'Password',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Rubik',
                      color: Color(0xFF78746D),
                    ),
                    fillColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(height:16 ,),
              ElevatedButton(
                onPressed: () {
                  // Validate returns true if the form is valid, or false otherwise.
                  if (_formKey.currentState!.validate()) {
                    // If the form is valid, display a snackbar. In the real world,
                    // you'd often call a server or save the information in a database.
                    // !!!!!ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(content: Text('')));
                        Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MainPage())
                    );
                  }
                },
                child: const Text('Sign up', style: TextStyle(fontSize:16,color: Colors.white, fontFamily: 'Rubik',fontWeight: FontWeight.w500),),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE3562A),
                  minimumSize: Size(380,56),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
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
    );
  }
}
