import 'package:flutter/material.dart';
import 'package:smart_home/add_device.dart';
import 'grid_background_painter.dart';
import 'dart:ui';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFFF),
      body: CustomPaint(
        painter: GridBackgroundPainter(),
        child: Center(
          child: Column(
           // mainAxisAlignment: MainAxisAlignment.center,
           children: [
               Align(
                 alignment:Alignment.topLeft,
               child: IconButton(onPressed: () {
               Navigator.pushNamed(context, '/login');
             },
                 icon:Icon(Icons.arrow_back_ios_new_rounded),
               ),
             ),
             Stack(
              children:[
              Image.asset('assets/homepage.png'),
                Positioned(
                  top: 230,
                  left: 20,
               child:Material(
                 elevation: 20,
                 color: Colors.black,
               borderRadius: BorderRadius.circular(10),
               child:  Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                    ),
                    color: Color.fromRGBO(178, 235, 242, 1),
                      borderRadius: BorderRadius.circular(10),),
                  child: Text(
                'HOMELOGY',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
                ),
                ),),

                 Positioned(
                  top: 268,
                  left: 40,
                  child:Material(
                    elevation: 20,
                    color: Colors.black,
                 borderRadius: BorderRadius.circular(10),
                  child:  Container(
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border.all(
                         color: Colors.black,
                      ),
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.deepPurple.withOpacity(1),
                    //     blurRadius: 30,
                    //     spreadRadius: 2,
                    //   )
                    // ]
                    ),
                  child: Text(
                    'Your Smart Home System',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                  ),
                ),
                  ],
                ),
             // const Divider(),
             const Divider(),

             Column(
               mainAxisAlignment: MainAxisAlignment.center,
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 SizedBox(
                   width: 200,
                   height: 60,
                   child: Material(
                     color: Colors.transparent,
                     child: InkWell(
                       borderRadius: BorderRadius.circular(20),
                       onTap: () {
                          Navigator.push(context,  MaterialPageRoute(builder: (_) =>AddDevice(),),
                          );
                       },

                       child: Card(
                         elevation: 20,
                         shadowColor: Colors.black,
                         color: Colors.yellow[100],
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(20),
                           side: BorderSide(
                             color: Colors.black,
                           )
                         ),
                           child: Center(
                             child: Text(
                               'Get Start',
                               style: TextStyle(
                                 fontSize: 27,
                                 fontWeight: FontWeight.w500,
                               ),
                             ),
                           ),
                         ),
                       ),
                     ),
                   ),



                 Text('Skip',style: TextStyle(fontSize: 16),),
               ],
             ),
           ],
          ),
        ),
      ),
    );
  }
}
