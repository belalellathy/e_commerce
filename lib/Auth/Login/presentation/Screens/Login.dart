import 'package:e_commerce/Auth/Login/presentation/cubit/login_state.dart';
import 'package:e_commerce/Auth/Login/presentation/cubit/login_cubit.dart';
import 'package:e_commerce/Auth/widgets/Text_From.dart';
import 'package:e_commerce/shared/utils/UIutils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
   LoginCubit logincubit=LoginCubit();

  @override
  Widget build(BuildContext context) {
    TextTheme texttheme = Theme.of(context).textTheme;
    return BlocProvider(
      create: (context) => logincubit,
      child: BlocListener<LoginCubit, LoginState>(
        listener: (_, state) {
           if(state is LoginLoading){

                UIutils.showloading(context);         
                }else if(state is LoginSuccess){
                  UIutils .hideloading(context);
                  UIutils.showmessage("Login success",Colors.green);
                  Navigator.pushReplacementNamed(context, 'home');
                           }else if(state is LoginError){
                            UIutils.hideloading(context);
                            UIutils.showmessage(state.error,Colors.red);
                           }
        },
        child:  Form(
            key: formKey,
            child: Scaffold(
              backgroundColor: Color(0xff004182),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.22,
                      child: Center(
                        child: Image.asset(
                          'assets/images/Group 5.png',
                          width: 237.w,
                          height: 71.1.h,
                        ),
                      ),
                    ),
                    Text("Welcome Back To Route", style: texttheme.displayLarge),
                    SizedBox(height: 10),
                    Text(
                      "Please sign in with your mail",
                      style: texttheme.displayMedium,
                    ),
                    SizedBox(height: 20),
                    Text("Email", style: texttheme.bodyLarge),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: TextForm(
                        controller: emailController,
                        emailOrPassword: "Email",
                        hintText: "Enter your email",
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("Password", style: texttheme.bodyLarge),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: TextForm(
                        controller: passwordController,
                        emailOrPassword: "Password",
                        hintText: "Enter your password",
                      ),
                    ),
                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text("Forgot Password ?", style: texttheme.bodyLarge),
                    ),
                    SizedBox(height: 20),
        
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.06,
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            logincubit.login(emailController.text, passwordController.text);

                          }

                        },
                        child: Text(
                          "Login",
                          style: texttheme.displayLarge!.copyWith(
                            color: Color(0xff004182),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Align(
                      alignment: Alignment.center,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, 'signup');
                        },
                        child: Text(
                          "Don't have an account? Sign Up",
                          style: texttheme.bodyLarge,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
        )
        );
      }
          
    
  }

