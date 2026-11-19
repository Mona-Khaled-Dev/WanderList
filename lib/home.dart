import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'main.dart';
import 'details.dart';

const dBlue = Color(0xFF38586c);
const dBrown = Color(0xFF290907);
const lBrown = Color(0xFF57473A);
const green = Color(0xFF6E8658);
const grey = Color(0xFFD0D5CE);
const cream = Color(0xFFEFE9E1);
const lBlue = Color(0xFF73A1B2);
const oWhite = Color(0xFFf4efe4);

const List<Map<String, String>> features =[
  {'name': 'BucketList',
  'image': 'https://cdn-icons-png.flaticon.com/512/14991/14991674.png',
  'description': 'Explore the World with your BucketList',},
  {'name': 'Destinations',
    'image': 'https://static.vecteezy.com/system/resources/previews/056/080/093/non_2x/illustration-mountain-trail-vector.jpg',
    'description': 'Visit your Dream Destinations, one destination at a time '},
  {'name': 'Recommendations',
    'image': 'https://static.vecteezy.com/system/resources/previews/047/223/698/non_2x/businessman-holding-stars-representing-feedback-rating-vector.jpg',
    'description': 'A curated list of recommendations based on your interests'},
  {'name': 'BudgetTracker',
    'image': 'https://img.magnific.com/premium-vector/budget_1271422-19894.jpg?semt=ais_hybrid&w=740&q=80',
    'description': 'Stay on budget for every trip'},];



class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
                itemCount: features.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (index == 0) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const BucketListDetails()),
                          );
                        }
                      },
                      child: Card(
                          child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 500,
                          height: 500,
                          child: Image.network(
                            features[index]['image'] ?? 'No image available',
                            fit: BoxFit.contain,
                          ),
                        ),
                        Text(features[index]['name']?? 'No name available',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily:'',
                            fontSize: 20,
                            color: dBrown,
                          )),
                        Text(features[index]['description']?? 'No description available',
                            style: TextStyle(
                              fontFamily:'',
                              fontSize: 12,
                              color: lBrown,)),

                        const SizedBox(height: 8),
                      ],
                    )
                  ),
                    );
                  }
              ),
              ),

      );
  }

}

