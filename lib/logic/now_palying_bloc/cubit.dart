
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflixkimit/data/movie_model.dart';
import 'package:netflixkimit/logic/now_palying_bloc/states.dart';

class NowPlayingCubit extends Cubit <NowPlayingStates>{
  NowPlayingCubit(): super(NowPlayingInitialStates());
  final dio =Dio();

  Future getNowPlayingMovie () async {
    emit(NowPlayingLoadingStates());
    try{
      //1-get data (response)
      // save to model
      final response= await dio.get('https://api.themoviedb.org/3/movie/now_playing?api_key=dfdbc5835d85db0d4b8e43b4abaf707b');
      if(response.statusCode==200){
        final x =MovieModel.fromJson(response.data);
        emit(NowPlayingSuccessStates(x));
       // MovieModel.fromJson(response.data);
      }

    }
        catch(e){
      emit(NowPlayingEroorStates(em: e.toString()));
        }
  }

}