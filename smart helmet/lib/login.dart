import 'package:flutter/material.dart';
import 'package:flutter_application_1/one.dart';
import 'package:flutter_application_1/signup.dart';
import 'package:flutter_application_1/login.dart';

class login extends StatelessWidget {
  const login({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            backgroundColor: Color(0xffF3E8FF),
            body: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/9.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: const [
                      Text(
                        '\t Login',
                        style: TextStyle(
                            fontSize: 40,
                            color: Color(0xffCE5959),
                            fontFamily: 'B'),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextFormField(
                      decoration: const InputDecoration(
                          hintText: 'Email Address',
                          prefixIcon: Icon(Icons.alternate_email),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffE4E7BB))),
                          filled: true,
                          fillColor: Color(0xffBACDDB)),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextFormField(
                      decoration: const InputDecoration(
                          hintText: 'Password',
                          prefixIcon: Icon(Icons.lock),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xffE4E7BB)),
                          ),
                          suffixIcon: Icon(Icons.visibility_off_outlined),
                          filled: true,
                          fillColor: Color(0xffBACDDB)),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 255),
                    child: Row(
                      children: const [
                        Text('Forget Password',
                            style: TextStyle(
                                color: Color(0xffCE5959), fontFamily: 'M'))
                      ],
                    ),
                  ),
                  SizedBox(height: 120),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ThreeSwitches()));
                    },
                    child: Container(
                      height: 50,
                      width: 300,
                      decoration: BoxDecoration(
                          color: Color(0xff89375F),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                          child: Text('Login',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontFamily: 'B'))),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Dont have an account?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Color(0xffCE5959), fontFamily: 'M'),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => signup()));
                        },
                        child: const Text(
                          '\tSignUp',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontFamily: 'M'),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )));
  }
}
