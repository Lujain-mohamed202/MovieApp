import 'package:flutter/material.dart';

class CustomcardGridView extends StatelessWidget {
  final String status;
  final String seatNumber;
  final VoidCallback onTap;

  const new({
    super.key,
    required this.status,
    required this.seatNumber,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: status == "Available"
            ? const Color.fromARGB(255, 16, 58, 93)
            : Colors.grey,
        child: Center(
          child: Text(
            seatNumber,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}
