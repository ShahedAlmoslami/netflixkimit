import 'package:flutter/material.dart';

class DetailWidget extends StatelessWidget {
  const DetailWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 287,
      child: ListView.builder(
        itemCount: 15,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context,  index){return Stack(
            children: [
              Image.asset('assets/image/detail_photo.png'
                , //width: double.infinity,
                fit: BoxFit.cover, ),
              Padding(padding:EdgeInsets.only(top: 40,left: 20),
              child: Icon(Icons.arrow_back_ios,size: 40,color: Colors.white,))
            ],

          );}),
    );
  }
}
