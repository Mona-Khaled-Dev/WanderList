import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home.dart';

const dBlue = Color(0xFF38586c);
const dBrown = Color(0xFF290907);
const lBrown = Color(0xFF57473A);
const green = Color(0xFF6E8658);
const grey = Color(0xFFD0D5CE);
const cream = Color(0xFFEFE9E1);
const lBlue = Color(0xFF73A1B2);
const oWhite = Color(0xFFf4efe4);

class BucketListDetails extends StatelessWidget {
  const BucketListDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
        ),
          body: Center(
              child:
              Column(
                children: [
                  Image.network('https://e7.pngegg.com/pngimages/712/149/png-clipart-youtube-blog-ucket-text-ucket-thumbnail.png'),

                        Text("Long description of bucketlist feature... aksmdpmgapignvaoewugvnegirwnfwrov",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily:'',
                            fontSize: 30,
                            color: dBrown,
                          )),

                        OutlinedButton(
                          onPressed:(){
                            print ('button pressed');
                          },
                          child: Text("Sign Up!"),
                          style: OutlinedButton.styleFrom(
                            backgroundColor:dBlue,
                            foregroundColor:oWhite,
                          ),

                        ),
                      ]

              ))
    );
  }
  void goback(BuildContext context, dynamic result){
    Navigator.pop(context, result);
  }
}

