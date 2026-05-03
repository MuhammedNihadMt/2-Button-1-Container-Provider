
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider2/controller/colorcontroller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firstColor = context.select<ColorController,Color>((c)=>c.firstColor);
        final secondColor = context.select<ColorController,Color>((c)=>c.secondColor);
    final thirdColor = context.select<ColorController,Color>((c)=>c.thirdColor);

    return Scaffold(
      appBar: AppBar(
        title: Text("Three Containers"),
        centerTitle: true,
      ),

      body: Padding(padding: 
      EdgeInsets.all(16),
      
        child: Column(
         children: [
          GestureDetector(onTap: () {
            context.read<ColorController>().clickFirstContainer();

          },
          child: Container(
            height: 80,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: firstColor,
              borderRadius: BorderRadius.circular(16)
            ),
            child: Text("Container 1"),
          ),
          ),

          SizedBox(height: 20,),

           GestureDetector(onTap: () {
            context.read<ColorController>().clickSecondContainer();

          },
          child: Container(
            height: 80,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: secondColor,
              borderRadius: BorderRadius.circular(16)
            ),
            child: Text("Container 2"),
          ),
          ),

          SizedBox(height: 24,),

          Container(
            height: 160,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: thirdColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text("Container three"),
          )
         ], 
         
          
        ),
      ),
      );
    

  }
}