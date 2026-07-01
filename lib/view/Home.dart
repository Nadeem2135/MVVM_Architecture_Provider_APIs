import 'package:flutter/material.dart';
import 'package:mvvm_r_provider/data/response/status.dart';
import 'package:mvvm_r_provider/res/colors.dart';
import 'package:mvvm_r_provider/utils/utils.dart';
import 'package:mvvm_r_provider/view_model/movie_view_model.dart';
import 'package:provider/provider.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  MovieViewModel movieViewModel= MovieViewModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    movieViewModel.fetchMovieListApi();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Movies", style: TextStyle(color: AppColors.whiteColor),),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: ChangeNotifierProvider(
        create: (BuildContext context) => movieViewModel,
        child: Consumer<MovieViewModel>(builder: (context, value, child){
          switch(value.moviesList.status){

            case Status.LOADING:
              return Center(child: CircularProgressIndicator());
            case Status.ERROR:
              return Center(child: Text(value.moviesList.message.toString()));
            case Status.COMPLETED:
              return ListView.builder(
                itemCount: value.moviesList.data!.movies!.length,
                  itemBuilder: (context, index){
                    return Card(
                      child: ListTile(
                        leading: Image.network(
                            value.moviesList.data!.movies![index].posterurl.toString(),
                          errorBuilder: (context, error, stack){
                              return Icon(Icons.error, color: Colors.red,);
                          },
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                        title: Text(value.moviesList.data!.movies![index].title.toString()),
                        subtitle: Text(value.moviesList.data!.movies![index].year.toString()),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            Text(Utils.averageRating(value.moviesList.data!.movies![index].ratings!).toStringAsFixed(1),),
                            Icon(Icons.star, color: Colors.yellow,),
                          ],
                        ),
                      ),
                    );
                  }
              );
            case null:
          }

          return Container();
        }),
      ),
    );
  }
}