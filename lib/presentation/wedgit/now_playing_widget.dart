import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflixkimit/logic/now_palying_bloc/cubit.dart';
import 'package:netflixkimit/logic/now_palying_bloc/states.dart';

class NowPlayingWidget extends StatelessWidget {
  const NowPlayingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NowPlayingCubit,NowPlayingStates>(
      builder: (context,state){
        if(state is NowPlayingLoadingStates){
          return const  Center(child: CircularProgressIndicator());
        }
        else {
         return SizedBox( 
            height: 400,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 15,
              itemBuilder: ( context,  index) { return Stack(
                  children: [
                    Image.asset('assets/image/nowpalyingtest.png'
                      , //width: double.infinity,
                      fit: BoxFit.cover, ),
                    Padding(padding:EdgeInsets.only(top: 330,left: 100),
                      child: Row(children:[
                        Container(
                          height: 15,
                          width: 15,
                          decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(8)

                          ),
                        ),
                        SizedBox(width: 8,),
                        Text('Now Playing',style: TextStyle(fontSize:24,fontWeight: FontWeight.w300,color: Colors.white ),)]),
                    ),



                  ]



              );},

            ),
          );

        }
      },

    );const Placeholder();
  }
}
