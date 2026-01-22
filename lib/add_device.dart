import 'package:flutter/material.dart';
import 'draw_circle.dart';
class AddDevice extends StatelessWidget {
   AddDevice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFFF),
        body:SingleChildScrollView(
        child:Column(
          children: [
            Container(
              width: 500,
              height: 100,
              decoration: BoxDecoration(
                color: Color.fromRGBO(178, 235, 242, 1),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.black,
                    width: 1,
                  ),
                ),
              ),
           child:Row(
           children: [
             IconButton(onPressed: () {
               Navigator.pushNamed(context, '/home');
             }, icon:Icon(Icons.arrow_back_ios_new_rounded),),
           Center(
          // alignment: Alignment.center,
             child: Text('Add a device',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold, ),),
             ),
          ],
           ),
            ),
            Container(
              height: 150,
              alignment: Alignment.center,
              child: Text('\n    When adding a device \n make sure signal is strong.',
                style: TextStyle(fontSize: 16,color: Colors.black),
              ),
            ),
            Stack(
           children:  [
             Container(
               width: 200,
              height: 200,
              child: CustomPaint(
                size: const Size(300, 300),
                painter: ConcentricCirclePainter(),
              ),
            ),
             Positioned(
               top: 72,
               left: 0,
               right: 0,
               child: Center(
                 child: Card(
                   color: Colors.deepPurple[200],
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(20),
                     side: BorderSide(
                       color: Colors.black,
                     )
                   ),
                   child: SizedBox(
                     width: 50,
                     height: 50,
                     child: Center(
                       child: Icon(
                         Icons.cell_tower,
                         color: Colors.black,

                         ),
                       ),
                     ),
                   ),
                 ),
               ),
           ],
            ),
          Container(
             height: 100,
           child:Center(
             child: SizedBox(
             width: 391,
               height: 60,
               child:Card(
                 elevation: 15,
                 shadowColor: Colors.black,
                 color: Colors.white,
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(20),
                   side: BorderSide(
                     color: Colors.black,
                   ),
                 ),
                  child: Stack(
                     children: [
                       Positioned(
                         top: 1,
                         bottom: 1,
                         left: 0,
                         right: 320,
                         child: Icon(Icons.tv_rounded),
                       ),
                       Positioned(
                         top: 18,
                         bottom: 5,
                         left: 60,
                         right: 10,
                         //alignment: Alignment.centerLeft,
                         child: Text(
                           'LCD-TV',
                           style: TextStyle(color: Colors.black),
                         ),
                       ),
                       Positioned(
                         bottom: 10,
                         left: 200,
                         right: 0,
                         child: Center(
                           child: ElevatedButton(
                             style: ElevatedButton.styleFrom(backgroundColor:Colors.black,shape: RoundedRectangleBorder(
                               borderRadius: BorderRadius.circular(10),
                             ),
                             ),
                             onPressed: () {
                               Navigator.pushNamed(context, '/connected');
                             },
                             child: Text('Add',style: TextStyle(color: Colors.white),),
                           ),
                         ),
                       )
                     ],
                   )
               ),
             ),
           ),
           ),
            Container(
              height: 60,
              child:Center(
                child: SizedBox(
                  width: 391,
                  height: 60,
                  child:Card(
                    elevation: 15,
                      shadowColor: Colors.black,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: Colors.black,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 1,
                            bottom: 1,
                            left: 0,
                            right: 320,
                            child: Icon(Icons.thermostat_auto_rounded),
                          ),
                          Positioned(
                            top: 18,
                            bottom: 5,
                            left: 60,
                            right: 10,
                            //alignment: Alignment.centerLeft,
                            child: Text(
                              'AC',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          Positioned(
                            bottom: 10,
                            left: 200,
                            right: 0,
                            child: Center(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor:Colors.black,shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                ),
                                onPressed: () {
                                  Navigator.pushNamed(context, '/connected');
                                },
                                child: Text('Add',style: TextStyle(color: Colors.white),),
                              ),
                            ),
                          )
                        ],
                      )
                  ),
                ),
              ),
            ),

          ],
        ),
        ),
    );
  }
}
