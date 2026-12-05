import 'package:flutter/material.dart';
import 'package:moviesapp/models/app_model.dart';
import 'package:moviesapp/providers/booking_provider.dart';
import 'package:moviesapp/providers/movie_provider.dart';
import 'package:provider/provider.dart';

class AddBoking extends StatelessWidget {
  new({super.key, required this.movie, required this.seat});
  Movie movie;
  Seats seat;

  final customername = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final Bookingprovider = context.read<BookingProvider>();
    final movieprovider = context.read<MovieProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 16, 58, 93),
        centerTitle: true,
        title: Text(
          "Add Movies",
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
          SizedBox(height: 15),
          Text("${seat.seatNumber}", style: TextStyle(fontSize: 15)),
          SizedBox(height: 15),

          TextField(
            controller: customername,
            decoration: InputDecoration(
              label: Text("FullName"),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () async {
              await Bookingprovider.post(
                seatId: seat.seatId,
                movieId: movie.id,
                customerName: customername.text,
              );

              await movieprovider.getmovie();

              Navigator.pop(context);
            },
            child: Text("Add Booking"),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}
