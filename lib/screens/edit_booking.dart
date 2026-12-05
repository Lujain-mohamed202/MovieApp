import 'package:flutter/material.dart';
import 'package:moviesapp/models/app_model.dart';
import 'package:moviesapp/providers/booking_provider.dart';
import 'package:moviesapp/providers/movie_provider.dart';
import 'package:provider/provider.dart';

class EditBooking extends StatelessWidget {
  new({super.key, required this.movie, required this.seat})
    : name = TextEditingController(text: seat.customerName ?? " ");
  Movie movie;
  Seats seat;
  final TextEditingController name;
 
  @override
  Widget build(BuildContext context) {
    final Bookingprovider = context.read<BookingProvider>();
    final movieprovider = context.read<MovieProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 16, 58, 93),
        centerTitle: true,
        title: Text(
          "Edit Movies",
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
            controller: name,
            decoration: InputDecoration(
              hint: Text(name.text),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () async {
              await Bookingprovider.put(
                bookingId: seat.bookingId!,
                customerName: name.text,
              );
              await movieprovider.getmovie();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Customer Name Updated Successfully"),
                ),
              );
              Navigator.pop(context);
            },
            child: Text("Edit"),
          ),
          SizedBox(height: 15),
          ElevatedButton(
            onPressed: () async {
              await Bookingprovider.delete(bookingId: seat.bookingId!);
              await movieprovider.getmovie();
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text("cancelled")));
              Navigator.pop(context);
            },
            child: Text("Delete"),
          ),
        ],
      ),
    );
  }
}
