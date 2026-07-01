

import 'package:mvvm_r_provider/data/network/BaseApiServices.dart';
import 'package:mvvm_r_provider/data/network/NetworkApiServices.dart';
import 'package:mvvm_r_provider/model/movies_model.dart';
import 'package:mvvm_r_provider/res/app_url.dart';

class MovieRepository {

  BaseApiServices _apiServices = NetworkApiServices();

  Future<MovieListModel> fetchMovieList()async{
    try
    {
      dynamic response = await _apiServices.getGetApiResponse(AppUrl.movieListUrl);
      return MovieListModel.fromJson(response);
    }
    catch(e)
    {
      throw e;
    }

  }

}