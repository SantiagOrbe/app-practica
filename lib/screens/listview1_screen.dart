import 'package:flutter/material.dart';

class Listview1Screen extends StatelessWidget {

  const Listview1Screen({super.key});

  final options = const ['Megaman', 'Antman', 'Super Mash', 'Steve'];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView tipo 1'),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: [
          ...options.map((gamers) => ListTile(
            title: Text(gamers),
            trailing: const Icon(Icons.arrow_forward_ios),
          ))
        ],
      )
    );
  }
}