import 'package:flutter/material.dart';
import 'package:smart_home/add_device.dart';
class TabHome extends StatelessWidget {
   TabHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFFF),
      body:SingleChildScrollView(
      child:Column(
        //mainAxisAlignment: MainAxisAlignment.center,
       children: [
         Stack(
          children:[
            Container(
              width: 500,
              height: 60,
              decoration: BoxDecoration(
                color: Color.fromRGBO(178, 235, 242, 1),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.black,
                    width: 1,
                  ),
                ),
              ),
            ),
            Padding(padding: EdgeInsets.only(left:10),
              child: FloatingActionButton(
                  elevation: 20,
                  heroTag: 'btn for connected',
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(31),
                    side: const BorderSide(color: Colors.black),
                  ),
                  child: Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: (){
                    Navigator.pushNamed(context,'/connected');
                  }
              ),
            ),
          ],
        ),
        SizedBox(height: 20,),
        InkWell(
          onTap: (){
            Navigator.pushNamed(context,'/room_device');
          },
       child: Container(
          //alignment: Alignment.center,
          width: 400,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: Colors.black),
            color: Colors.white,
          ),
          //color: Colors.white,

          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            // crossAxisAlignment: CrossAxisAlignment,
            children: [
              Align(
                child:Container(
                  width:150,
                  height: 200,
                  color: Colors.deepPurple[100],
                  child: Icon(Icons.living_outlined,size: 100,),
                ),
              ),
              Column(
                //mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Living Room',style: TextStyle(fontSize: 20),),
                  Text('3/5 device ON',style: TextStyle(fontSize: 20)),
                  SizedBox(
                    height: 35,
                    width: 60,
                    child:Card(
                      color: Colors.black,
                      child: Center(
                        child:Text('25 c',style: TextStyle(color: Colors.white,),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
        ),
        SizedBox(height: 20,),
        Container(
          //alignment: Alignment.center,
          width: 400,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: Colors.black),
            color: Colors.white,
          ),
          //color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            // crossAxisAlignment: CrossAxisAlignment,
            children: [
              Align(
                child:Container(
                  width:150,
                  height: 200,
                  color: Colors.yellow[200],
                  child: Icon(Icons.bathroom_outlined,size: 100,),
                ),
              ),
              Column(
                //mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Bath Room',style: TextStyle(fontSize: 20),),
                  Text('1/3 device ON',style: TextStyle(fontSize: 20)),
                  SizedBox(
                    height: 35,
                    width: 60,
                    child:Card(
                      color: Colors.black,
                      child: Center(
                        child:Text('21 c',style: TextStyle(color: Colors.white,),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
        SizedBox(height: 20,),
        Container(
          //alignment: Alignment.center,
          width: 400,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: Colors.black),
            color: Colors.white,
          ),
          //color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            // crossAxisAlignment: CrossAxisAlignment,
            children: [
              Align(
                child:Container(
                  width:150,
                  height: 200,
                  color: Color.fromRGBO(178, 235, 242, 1),
                  child: Icon(Icons.bed_rounded,size: 100,),
                ),
              ),
              Column(
                //mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Living Room',style: TextStyle(fontSize: 20),),
                  Text('3/5 device ON',style: TextStyle(fontSize: 20)),
                  SizedBox(
                    height: 35,
                    width: 60,
                    child:Card(
                      color: Colors.black,
                      child: Center(
                        child:Text('25 c',style: TextStyle(color: Colors.white,),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 20,height: 30,),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow[100],
            elevation: 20,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.black),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>AddDevice(),
              ),
            );
          },

          child: const Text('+ Add Room'),
        ),

        ],
    ),
      ),
    );
  }
}
