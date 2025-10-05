import 'package:e_commerce/Auth/Login/data/data_source/Localdatasource/login_local_data_source.dart';
import 'package:e_commerce/Auth/Login/data/data_source/Localdatasource/login_sharedpref_data_source.dart';
import 'package:e_commerce/Auth/Login/presentation/Screens/Login.dart';
import 'package:e_commerce/Auth/Login/presentation/cubit/login_cubit.dart';
import 'package:e_commerce/Auth/Signup/presentation/screens/Sign_Up.dart';
import 'package:e_commerce/Home/Screens/main_screen.dart';
import 'package:e_commerce/app_bloc_observer.dart';
import 'package:e_commerce/shared/Theme/textstyle.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


void main() {
   WidgetsFlutterBinding.ensureInitialized();
     Bloc.observer = MyBlocObserver();
 
  runApp(
    
    MultiBlocProvider(providers: [
      BlocProvider(create: (context) => LoginCubit(),)

    ], child:  const Main())
   );
}

class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
     final LoginLocalDataSource login_local_data_source =LoginSharedprefDataSource();
     login_local_data_source.gettoken();

    return SafeArea(
      
      bottom: false,
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        child: MaterialApp(
          
          theme: ThemeData(textTheme: AppTextTheme.lightTextTheme),
          debugShowCheckedModeBanner: false,
          initialRoute: 'home',
          routes: {
            'Login': (context) => Login(),
            'signup': (context) => SignUp(),
            'home': (context) => MainScreen(),
          },
        ),
      ),
    );
  }
}
