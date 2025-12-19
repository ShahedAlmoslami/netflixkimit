import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflixkimit/logic/popular_bloc/state.dart';

import '../../data/movie_model.dart';

class PopularCubit extends Cubit<PuplarStates> {
  PopularCubit(): super(PuplarInitialStates());
  final dio =Dio();
  Future getPopularMovies () async{
    emit(PuplarLoadingStates());
    try{
      final  response =await dio.get('');
      if(response.statusCode==200){
        final x =MovieModel.fromJson(response.data);
        emit(PuplarSuccessStates(x));
      }
    }
        catch(e){
          emit(PuplarEroorStates(em: e.toString()));

        }
  }


}