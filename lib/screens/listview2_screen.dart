import 'package:flutter/material.dart';

class Listview2Screen extends StatelessWidget {

  const Listview2Screen({super.key});

  final options = const ['Megaman', 'Antman', 'Super Mash', 'Steve'];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ListView tipo 2',
        ),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),
      body: ListView.separated(
        itemCount: options.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(options[index]),
          trailing: const Icon(Icons.arrow_forward_ios_outlined),
          onTap: () {},
        ),
        separatorBuilder: ( _, __ ) => const Divider(),
      )
    );
  }
}