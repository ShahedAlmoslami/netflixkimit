import 'package:flutter/material.dart';
import 'package:rich_readmore/rich_readmore.dart';

import '../wedgit/detail_widget.dart';
import '../wedgit/related_movies_widget.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailWidget(),
          SizedBox(height: 20,),
          Text(
            'Star Wars: The Last Jedi',style: TextStyle(fontWeight:FontWeight.w500,fontSize: 24, color: Color.fromRGBO(188, 188, 188, 1)),),
            SizedBox(height: 20,),
            Row(
              children: [
                Icon(Icons.access_time_outlined,color: Color.fromRGBO(188, 188, 188, 1)),SizedBox(width: 10,),
                Text(
                  '152 minutes',style: TextStyle(fontSize: 12,fontWeight:FontWeight.w400,color: Color.fromRGBO(188, 188, 188, 1) ),),
                SizedBox(width: 60,),
                Icon(Icons.star,color: Color.fromRGBO(188, 188, 188, 1)),SizedBox(width: 10,),
                Text(
                  '7.0 (IMDb)',style: TextStyle(fontSize: 12,fontWeight:FontWeight.w400,color: Color.fromRGBO(188, 188, 188, 1) ),),]),
                SizedBox(height: 20,),

            Divider(
              color: Color.fromRGBO(188, 188, 188, 1),
              indent: 20,              //  distance from left
              endIndent: 20,           // distance from right

            ),
                SizedBox(height: 10,),
                Text(
                  'Genre:Action',style: TextStyle(fontWeight:FontWeight.w500,fontSize: 24, color: Color.fromRGBO(188, 188, 188, 1)),),
                SizedBox(height: 10,),
                Divider(
                  color: Color.fromRGBO(188, 188, 188, 1),
                  indent: 20,              //  distance from left
                  endIndent: 20,           // distance from right

                ),
                SizedBox(height: 20,),
                Text(
                  'Description',style: TextStyle(fontWeight:FontWeight.w500,fontSize: 24, color: Color.fromRGBO(188, 188, 188, 1)),),
                SizedBox(height: 20,),
                RichReadMoreText.fromString(
                  text:
                  'Rey (Daisy Ridley) finally manages to find the legendary Jedi knight, Luke Skywalker (Mark Hamill) on an island with a magical aura. The heroes of The Force Awakens including Leia, Finn Read more..',
                  textStyle: TextStyle(color: Colors.grey),
                  settings: LengthModeSettings(
                    trimLength: 20,
                    trimCollapsedText: 'Read More',
                    trimExpandedText: ' Read less ',
                    onPressReadMore: () {
                      /// specific method to be called on press to show more
                    },
                    onPressReadLess: () {
                      /// specific method to be called on press to show less
                    },
                    lessStyle: TextStyle(color: Color.fromRGBO(255, 255, 255, 1)),
                    moreStyle: TextStyle(color: Color.fromRGBO(255, 255, 255, 1)),
                  ),
                ),
                SizedBox(height: 20,),
                Text(
                  'Related Movies',style: TextStyle(fontWeight:FontWeight.w500,fontSize: 24, color: Color.fromRGBO(188, 188, 188, 1)),),
                SizedBox(height: 20,),
                RelatedMovies(),






              ],
            ),
      )
        
        
        
        

            

    );
  }
}
