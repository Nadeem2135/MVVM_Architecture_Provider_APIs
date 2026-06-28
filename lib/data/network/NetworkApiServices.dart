import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mvvm_r_provider/data/app_exceptions.dart';
import 'package:mvvm_r_provider/data/network/BaseApiServices.dart';

class NetworkApiServices extends BaseApiServices{


  // for get api
  @override
  Future<dynamic> getGetApiResponse(String url) async {

    dynamic responseJson;
    try
    {
      final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);

    }on SocketException{
      FetchAppException('No internet connection');
    }

    return responseJson;
  }





  // for post api
  @override
  Future<dynamic> getPostApiResponse(String url, dynamic data) async{

    dynamic responseJson;
    try
    {
      final response = await http.post(Uri.parse(url,), body: data, headers: {'x-api-key' : 'enter your own api key'}).timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);

    }on SocketException{
      FetchAppException('No internet connection');
    }

    return responseJson;

  }





  dynamic returnResponse (http.Response response) {

    switch(response.statusCode){
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
        default:
          throw FetchAppException("Error occurred while communicating with server " + "with status code " + response.statusCode.toString());
    }

  }

}