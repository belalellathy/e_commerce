import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
 final List <String> images =[
  "assets/images/HEADSET.png",
  "assets/images/MakeUp.png",
  "assets/images/Laptops.png"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        
        children: [
         SizedBox(
          height: 200.h,
           child: CarouselSlider(
            
            
            items: images.map((image) => SizedBox(
              width: double.infinity,
              child: Image.asset(image))).toList(), 
           options: CarouselOptions(
            
            viewportFraction: 1,
            height: 200.h,
            enlargeCenterPage: true,
            autoPlay: true
           )),
         ),
          SizedBox(height: 20.h,),
         Row(
           children: [
             Align(
              alignment: Alignment.centerLeft,
               child: Text(
                "Categories",
                style: TextTheme.of(context).bodyLarge!.copyWith(color: Colors.black),
               ),
             ),
              Spacer(),
              Text(
                "View All",
                style: TextTheme.of(context).bodyMedium,
               ),     
           ],
           
         )
         
        
         
          
          
      
      
        ],
      ),
    );
  }
}