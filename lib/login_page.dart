import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:smart_home/home_page.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.deepPurple[100],
      body: Stack(
        children: [
          Center(
         child: Container(
            width: 400,
            height: 500,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(60),
              border: Border.all(
                color:Colors.white,
                width: 0,
              ),
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.asset(
              'assets/login.jpg',
              fit: BoxFit.fill,

            ),
          ),
          ),


            Positioned(
            bottom: 60, // move up/down
            left: 40,   // horizontal padding
            right: 40,
    child: SizedBox(
    width: 300,
    height: 180,
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
                child:Column(
                children: [
                  Text('Welcome To LoginPage!!',
                  style:TextStyle(color: Colors.deepPurple[200],fontWeight: FontWeight.bold,fontSize:15),),
                  TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your email',
                    prefixIcon: Icon(Icons.email),
                    border: InputBorder.none,
                  ),
                ),

                  TextField(
                    keyboardType: TextInputType.visiblePassword,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter your Password',
                      prefixIcon: Icon(Icons.lock),
                      border: InputBorder.none,
                    ),
                  ),
                  SizedBox(
                    width: 200,
                 child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor:Colors.deepPurple[200],shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) =>Homepage()),
                      );
                    },
                    child: const Text('Login',style: TextStyle(fontSize: 16),),
                  )
                  ),
                ],
                ),
              ),
    ),
            ),
    ],
      ),
    );
  }
}
