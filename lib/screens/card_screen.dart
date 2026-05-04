import 'package:fl_components/widgets/widgets.dart';
import 'package:flutter/material.dart';



class CardScreen extends StatelessWidget {

  const CardScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Card Widget'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [

          const CustomCard(),
          const SizedBox(height: 10),

          const Customcard2(
            imageUrl: 'https://images.photowall.com/products/60869/azores-mountain-landscape-1.jpg?h=699&q=85',
            name: 'Paisaje brillante como el sol de tus ojos<3.'
            ),
          const SizedBox(height: 10),

          const Customcard2(
            imageUrl: 'https://assets.tommackie.com/wp-content/uploads/2021/05/25133428/190253-1.jpg',
            name: 'Asi se pone el mundo cuando sonries:).'
            ),      
          const SizedBox(height: 10),

          const Customcard2(
            imageUrl: 'https://digital-photography-school.com/wp-content/uploads/flickr/5661878892_15fba42846_o.jpg'

          ),
        ],
      )
    );
  }
}

