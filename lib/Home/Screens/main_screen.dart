import 'package:e_commerce/Home/Screens/home_screen.dart';
import 'package:e_commerce/Home/widgets/search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget>pages = [
    HomeScreen(),
    Center(child: Text("Category"),),
    Center(child: Text("Love"),),
    Center(child: Text("Profile"),),
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       leadingWidth: 100.w,
      
        leading: Padding(
          padding:  EdgeInsets.symmetric(vertical: 8,horizontal: 16),
          child: Image.asset('assets/images/Group 5.png', fit: BoxFit.fill,
          width: 66.w,
          height: 22.h,
          color: Color(0xff004182),
          ),
        ),
        centerTitle: true,
      ),
      
      bottomNavigationBar: BottomNavigationBar(
        
        
        currentIndex: selectedIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xff004182),
        unselectedItemColor: Colors.white,
        items:  [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home',
          activeIcon: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20)
            ),
            padding: EdgeInsets.all(8),
            child: Icon(Icons.home_filled, color: Color(0xff004182),),
          ),
          ),
          BottomNavigationBarItem(icon: SvgPicture.asset("assets/SVG/category (1) 3.svg"), label: 'Search',
          activeIcon: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20)
            ),
            padding: EdgeInsets.all(8),
            child: SvgPicture.asset("assets/SVG/category (1) 3.svg",
            colorFilter: ColorFilter.mode(Color(0xff004182), BlendMode.srcIn),
            ),
          ),
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Love',
          activeIcon: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20)
            ),
            padding: EdgeInsets.all(8),
            child: Icon(Icons.favorite_border, color: Color(0xff004182),),)
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile',
          activeIcon: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20)
            ),
            padding: EdgeInsets.all(8),
            child: Icon(Icons.person, color: Color(0xff004182),),)
          ),
        ],
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
      ),
      body:  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 10.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            SizedBox(
              width: 348.w,
              height: 50.h,
              child: Search()),
            
            SvgPicture.asset("assets/SVG/Group 23.svg"
            ,width: 24.w,
            height: 24.h,
            )
          ],),
          SizedBox(height: 20.h,),
          Expanded(
            child: GestureDetector(
              onTap: () {
              FocusScope.of(context).unfocus();
                setState(() {
                });
              },
            
              child: pages[selectedIndex]),
          ),
          ],
        ),
      ),
    );
  }
}