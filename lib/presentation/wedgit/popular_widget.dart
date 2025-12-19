import 'package:flutter/material.dart';

class Popular extends StatelessWidget {
  const Popular({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 161,
      child: ListView.builder(
        itemCount: 15,
          scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {  return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Image.asset('assets/image/popular.png'),
        ); },)
      ,
    );

  }
}
