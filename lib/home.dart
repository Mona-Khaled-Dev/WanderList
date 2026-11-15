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
  'image': 'https://e7.pngegg.com/pngimages/712/149/png-clipart-youtube-blog-ucket-text-ucket-thumbnail.png',
  'description': 'Explore the World with your BucketList',},
  {'name': 'Destinations',
    'image': 'https://png.pngtree.com/png-vector/20250603/ourmid/pngtree-interactive-maps-of-hiking-trails-for-camping-exclusive-destinations-luxury-travel-vector-png-image_16418385.png',
    'description': 'Visit your Dream Destinations, one destination at a time '},
  {'name': 'Recommendations',
    'image': 'https://png.pngtree.com/png-vector/20220813/ourmid/pngtree-star-review-rgb-color-icon-task-satisfaction-clip-art-vector-png-image_33191168.png',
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
                  return Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.network(features[index]['image']?? 'No image available',
                          width: 100,
                          height: 100,),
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
                    if (index == 0)
                    GestureDetector(onTap: (){
                      Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BucketListDetails()),

                      );
                    }
                    )




 ],
                    )
                  );
                  }
              ),
              ),

      );
  }
  //Widget home(BuildContext context){
    //return 'home.dart';
  //}

}

