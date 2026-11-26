import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'main.dart';
import 'details.dart';
import 'home.dart';

const dBlue = Color(0xFF38586c);
const dBrown = Color(0xFF290907);
const lBrown = Color(0xFF57473A);
const green = Color(0xFF6E8658);
const grey = Color(0xFFD0D5CE);
const cream = Color(0xFFEFE9E1);
const lBlue = Color(0xFF73A1B2);
const oWhite = Color(0xFFf4efe4);

class Login extends StatefulWidget{
  const Login({super.key});

  
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisaible= false;


  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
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
      child: Column(
        children:[
          Padding(padding: EdgeInsets.only(top: 20)),
          Text("Welcome Back!",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: '',
            fontSize: 30,
            color: dBrown,
          ),),
          Padding(padding: EdgeInsets.only(bottom: 30)),

          SizedBox(
            width: 300,
          child: Form(
            key: _formKey,
            child:Column(
          children:[ 
           TextFormField(
            //autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              labelText: "Name",
              hintText: "Enter your name ",
              border: OutlineInputBorder(),
            ),
            validator: (value){
               if (value == null || value.isEmpty) {
                 return "Please enter your name";
               }
               return null;
            },
            onChanged: (value){
              print("User typed: $value");
            },
            ),

            Padding(padding: EdgeInsets.only(bottom: 10)),
            TextFormField(
              obscureText: !isPasswordVisaible,
              //autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              labelText: "Password",
              hintText: "Enter your password ",
              border: OutlineInputBorder(),
            suffixIcon: IconButton(onPressed: (){
              setState(() {
                isPasswordVisaible=!isPasswordVisaible;
              });
            }, icon: Icon(
              isPasswordVisaible
              ? Icons.visibility
              : Icons.visibility_off,
            )),),
            validator: (value){
               if (value == null || value.isEmpty ) {
                 return "Please enter your password";
               }
               if(value.length<6){
                return "Password must be at least 6 character";
               }
               return null;
            },
            ),
          Padding(padding: EdgeInsets.only(bottom: 10)),
          ElevatedButton(onPressed: (){
            if (_formKey.currentState!.validate()){
              ScaffoldMessenger.of(context)
              .showSnackBar(
                const SnackBar(content: Text("Login Successful"),),
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Home(),),);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor:dBlue ,
            foregroundColor: oWhite ,
          ), 
          child: Text("Login")),
          ],
          ),
          ),
    ),
    
      ], 
    
      ),
     ),  
    );
  }

}