import 'package:fl_components/theme/app_theme.dart';
import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {

  double _sliderValue = 100;
  bool _sliderEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sliders & Checks'),
      ),
      body: Column(
        children: [
          Slider.adaptive(
            min: 59,
            max: 400,
            value: _sliderValue,
            activeColor: AppTheme.primary,
            onChanged: _sliderEnabled 
              ?
                (value) {             
                  setState(() {
                    _sliderValue = value;
                  });
                }
              : null
          ),

          CheckboxListTile(
            value: _sliderEnabled, 
            title: const Text('Habilitar slider'),
            activeColor: AppTheme.primary,
            onChanged: (value) => {
              setState(() {
                _sliderEnabled = value ?? true;
              })
            }
          ),

          SwitchListTile.adaptive(
            value: _sliderEnabled, 
            title: const Text('Habilitar slider'),
            activeThumbColor: AppTheme.primary,
            onChanged: (value) => {
              setState(() {
                _sliderEnabled = value ;
              })
            }
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Image(
                image: const NetworkImage('https://legobatmangame.com/_astro/batman-full.BEpAY7Gd_1BVPr3.png'),
                fit: BoxFit.contain,
                width: _sliderValue,
              ),
            ),
          ),
      
          const SizedBox(height: 60,)
        ],
      ),
    );
  }
}