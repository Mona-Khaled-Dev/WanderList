import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home.dart';
import 'login.dart';

void main() {
  runApp(const MainApp());
}
const dBlue = Color(0xFF38586c);
const dBrown = Color(0xFF290907);
const lBrown = Color(0xFF57473A);
const green = Color(0xFF6E8658);
const grey = Color(0xFFD0D5CE);
const cream = Color(0xFFEFE9E1);
const lBlue = Color(0xFF73A1B2);
const oWhite = Color(0xFFf4efe4);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home: Builder(
          builder: (context) => Scaffold(
          appBar: AppBar(
            backgroundColor: const Color(0xFF38586c),
            title: Text(
              'WanderList',
              style: GoogleFonts.eduNswActCursive(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: oWhite,
              ),
            ),
          actions: [
            
             TextButton(
              onPressed: (){
                Navigator.push(
                  context,
                  
                  MaterialPageRoute(
                    builder: (context) => const Login(),),);
              }, 
              child: const Text('Login'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white, 

              ),
              ),
             Padding(padding :const EdgeInsets.only(right: 16.0)),    
              
          ],
          ),
          body: Center(
              child:
              Column(
                children: [
                  Image.network(
                    'https://media.istockphoto.com/id/1370510829/vector/map-world-seperate-countries-blue-with-white-outline.jpg?s=612x612&w=0&k=20&c=xM11CVIE6THv9bCcr_xRXb74ZWYQYIcq3YsQB5NSF68=',
                    fit: BoxFit.cover,
                  ),
                  Text("Explore the World",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: '',
                        fontSize: 30,
                        color: dBrown,
                      )),
                  Text(
                      "What's your dream destination? Let's check it off your WanderList!",
                      style: TextStyle(
                        fontFamily: '',
                        fontSize: 18,
                        color: dBrown,)),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(

                          onPressed: () {
                            print('button pressed');
                          },
                          child: Text("Book Now"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: dBlue,
                            foregroundColor: oWhite,
                          ),

                        ),
                        OutlinedButton(
                            onPressed: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => const Home(),),);
                            },
                            child: Text("Learn More"),
                            style: ElevatedButton.styleFrom(
                              foregroundColor: dBlue,)
                        )
                      ]
                  )
                ],
              ))
          )),
    );
  }
}


