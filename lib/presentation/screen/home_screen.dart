import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:netflixkimit/logic/now_palying_bloc/cubit.dart';
import 'package:netflixkimit/presentation/wedgit/now_playing_widget.dart';
import 'package:netflixkimit/presentation/wedgit/popular_widget.dart';

import '../wedgit/top_rated_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=> NowPlayingCubit()..getNowPlayingMovie(),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NowPlayingWidget(),
            Padding(padding:EdgeInsets.only(left: 20) ,
                child:Text('Popular on Netflix',style:TextStyle(fontWeight:FontWeight.w700,fontSize: 20,color: Colors.white ) ,)),
            SizedBox(height: 6,),
            Popular(),
           SizedBox(height: 15,),
            Padding(padding:EdgeInsets.only(left: 20) ,
                child:Text('Top Rated',style:TextStyle(fontWeight:FontWeight.w700,fontSize: 20,color: Colors.white ) ,)),
           SizedBox(height: 6,),
           TopRated(),

          ],
        ),
      ),
    );
  }
}
