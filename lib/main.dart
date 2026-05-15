import 'package:flutter/material.dart';

void main() {
  runApp(const SalonKucingApp());
}

class SalonKucingApp extends StatelessWidget {
  const SalonKucingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Salon Kucing',
      home: const Scaffold(
        body: Center(
          child: Text('Salon Kucing'),
        ),
      ),
    );
  }
}

