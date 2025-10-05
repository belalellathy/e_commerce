import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Search extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
   Search({ super.key});


  @override
  Widget build(BuildContext context) {
    return TextField(
      
          controller: searchController,
         
          style: TextStyle(
            color: Colors.black,
          ),
          decoration: InputDecoration(
           
            
            prefixIcon: Icon(Icons.search, color: Color(0xff004182),),
            hintText: 'what are you looking for?',
            filled: false,
            hintStyle: TextStyle(
              color: Color(0xff06004F),
              fontSize: 16.sp,
              fontWeight: FontWeight.w200
            ),
            disabledBorder: OutlineInputBorder(

              borderRadius: BorderRadius.circular(28),
              borderSide: BorderSide(
                color: Color(0xff004182),
                width: 1.w,

              )
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: BorderSide(
                color: Color(0xff004182),
                width: 1.w,

              )
            )
          ),
        );
  }
}