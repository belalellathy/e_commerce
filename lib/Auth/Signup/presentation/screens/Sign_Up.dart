import 'package:e_commerce/Auth/Signup/data/model/signup_request.dart';
import 'package:e_commerce/Auth/Signup/presentation/cubit/signup_cubit.dart';
import 'package:e_commerce/Auth/Signup/presentation/cubit/signup_states.dart';
import 'package:e_commerce/Auth/widgets/Text_From.dart';
import 'package:e_commerce/shared/utils/UIutils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController nameController = TextEditingController();

  final TextEditingController mobileController = TextEditingController();

  SignupCubit signupCubit= SignupCubit();

  @override
  Widget build(BuildContext context) {
    TextTheme texttheme = Theme.of(context).textTheme;
    return BlocProvider(
      create: (context) => signupCubit ,
      
      child: BlocListener<SignupCubit,SignupStates>(
      
        listener: (context, state) {
          if (state is SignuploadingState){
            UIutils.showloading(context);

          }else if(state is SignupsuccesState){
            UIutils.hideloading(context);
            UIutils.showmessage("Account Created", Colors.green);
              Navigator.pushReplacementNamed(context, 'home');  
            
          }
          else if (state is SignupErrorState){
              UIutils.hideloading(context);
            UIutils.showmessage(state.error, Colors.red);
          }
        },
        child:  Scaffold(
          backgroundColor: Color(0xff004182),
          body: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.2,
                      child: Center(
                        child: Image.asset(
                          'assets/images/Group 5.png',
                          width: 285.w,
                          height: 104.h,
                        ),
                      ),
                    ),
                    Text("Full Name", style: texttheme.bodyLarge),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: TextForm(
                        controller: nameController,
                        hintText: "Enter your full name",
                        emailOrPassword: "Full Name",
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("Mobile Number", style: texttheme.bodyLarge),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: TextForm(
                        controller: mobileController,
                        hintText: "Enter your mobile number",
                        emailOrPassword: "Mobile Number",
                      ),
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
                    SizedBox(height: 50),
        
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
                            signupCubit.signup(
                              SignupRequest(
                                name: nameController.text, 
                                email: emailController.text,
                               password: passwordController.text,
                                phone: mobileController.text)
                            );
                          }
                        },
                        child: Text(
                          "Sign Up",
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
                          Navigator.pushReplacementNamed(context, 'Login');
                        },
                        child: Text(
                          "Already have an account? Sign In",
                          style: texttheme.bodyLarge,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
