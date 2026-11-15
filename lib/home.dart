import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          appBar: AppBar(
              backgroundColor: dBlue,
              leading: IconButton(icon: Icon(Icons.menu, color: oWhite), onPressed: () {  },),
              title: Text(
                'WanderList',
                style: GoogleFonts.eduNswActCursive(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: oWhite,
                ),
              ),
              actions: [IconButton(icon: Icon(Icons.person, color: oWhite), onPressed: () {  },),]
          ),
          body: Center(
              child:
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,),
                itemCount: 4,
                  itemBuilder: (context, index) {
                  return Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.(image: image),
                        conct SizedBox(height: 8),
                        Text('')


                      ],
                    )
                  )
                  }
                  },
              ))
      ),
    );
  }
}

