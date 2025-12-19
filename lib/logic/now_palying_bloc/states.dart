import 'package:netflixkimit/data/movie_model.dart';

class NowPlayingStates{}

class NowPlayingLoadingStates extends NowPlayingStates{}

class NowPlayingSuccessStates  extends NowPlayingStates{
  final MovieModel movieListResponse;
  NowPlayingSuccessStates(this.movieListResponse);
}

class NowPlayingEroorStates  extends NowPlayingStates{
  final String em;
  NowPlayingEroorStates({required this.em});
}

class NowPlayingInitialStates extends NowPlayingStates{}