import 'package:flutter/material.dart';

class RelatedMovies extends StatelessWidget {
  const RelatedMovies({super.key});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 70,
      child: ListView.builder(
        itemCount: 15,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {  return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Image.asset('assets/image/related_movies.png'),
        ); },)
      ,
    );
  }
}
