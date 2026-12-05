import 'package:flutter/material.dart';
import 'package:moviesapp/models/app_model.dart';
import 'package:moviesapp/providers/movie_provider.dart';
import 'package:moviesapp/screens/add_boking.dart';
import 'package:moviesapp/screens/edit_booking.dart';
import 'package:moviesapp/widgets/customcard.dart';
import 'package:provider/provider.dart';

class SeatsScreen extends StatelessWidget {
  new({super.key, required this.movie});
  Movie movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 16, 58, 93),
        centerTitle: true,
        title: Text(
          movie.name,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          Card(
            elevation: 15,
            child: Row(
              spacing: 10,
              children: [
                Image.network(movie.poster, width: 150, height: 150),
                Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .center,
                  spacing: 10,
                  children: [
                    Text(
                      movie.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: .start,
                      children: [Icon(Icons.date_range), Text(movie.showDate)],
                    ),
                    Row(
                      mainAxisAlignment: .start,
                      children: [
                        Icon(Icons.timer_sharp),
                        SizedBox(width: 15),
                        Text(movie.showTime),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 20),
          Text("Select your seat"),

          Consumer<MovieProvider>(
            builder: (context, value, child) {
              final provider = value.appmodel?.model;

              if (provider == null) {
                value.getmovie();

                return const Center(child: CircularProgressIndicator());
              }

              final currentMovie = provider.firstWhere(
                (item) => item.id == movie.id,
              );

              final seats = currentMovie.seats;

              return Expanded(
                child: GridView.builder(
                  itemCount: seats.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                  ),
                  itemBuilder: ((context, index) {
                    return CustomcardGridView(
                      status: seats[index].status,
                      seatNumber: seats[index].seatNumber,
                      onTap: () {
                        if (seats[index].status == "Available") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  AddBoking(movie: movie, seat: seats[index]),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  EditBooking(movie: movie, seat: seats[index]),
                            ),
                          );
                        }
                      },
                    );
                  }),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
