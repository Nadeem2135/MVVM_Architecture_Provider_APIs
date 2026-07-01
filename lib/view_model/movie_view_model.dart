import 'package:flutter/cupertino.dart';
import 'package:mvvm_r_provider/data/response/api_response.dart';
import 'package:mvvm_r_provider/model/movies_model.dart';
import 'package:mvvm_r_provider/repository/movie_repository.dart';

class MovieViewModel with ChangeNotifier {


  final _myRepo = MovieRepository();

  ApiResponse<MovieListModel> moviesList = ApiResponse.loading();

  setMoviesList(ApiResponse<MovieListModel> response){
    moviesList = response;
    notifyListeners();
  }

  Future<void> fetchMovieListApi() async {

    setMoviesList(ApiResponse.loading());
    _myRepo.fetchMovieList().then((value){
    setMoviesList(ApiResponse.completed(value));
    }).onError((error, stackTrace){
    setMoviesList(ApiResponse.error(error.toString()));
    });

  }

}