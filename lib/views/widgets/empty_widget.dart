import 'package:flutter/material.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        // Give each item a random background color
        color: Colors.white,
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image(
                image: AssetImage('assets/images/empty.png'),
                fit: BoxFit.cover,
                height: 100,
              ),
              Text(
                'មិនមានទិន្នន័យ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
