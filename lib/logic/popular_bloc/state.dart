

import 'package:netflixkimit/data/movie_model.dart';

class PuplarStates{}
class PuplarInitialStates extends PuplarStates{}

class PuplarLoadingStates extends PuplarStates{}

class PuplarSuccessStates  extends PuplarStates{
  final MovieModel movieListResponse;
  PuplarSuccessStates(this.movieListResponse);
}

class PuplarEroorStates  extends PuplarStates{
  final String em;
  PuplarEroorStates({required this.em});
}

