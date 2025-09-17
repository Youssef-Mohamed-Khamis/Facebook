import 'package:facebook/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'Custom_text_form.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 40),
              Center(
                child: SizedBox(
                  height: 100,
                  width: 100,
                  child: Image.asset(
                    "assets/image/RoundedLogo.png",

                  ),
                ),
              ),
              SizedBox(height: 50),
              Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextFormField(
                        hintText: 'Mobile Number or Email Address'),
                    SizedBox(height: 23),
                    CustomTextFormField(
                      hintText: 'Password',
                      suffixIcon: Icons.visibility_off,
                    ),
                    SizedBox(height: 30),
                    CustomElevatedButton(
                      onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>  HomeScreen()),),
                      text: "Login",
                      backGroundColor: Color(0xff1877F2),
                      forGroundColor: Colors.white,
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Forget Password ?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff898F9C),
                  ),
                ),
              ),
              SizedBox(height: 100,),
              CustomElevatedButton(
                text: "Create Account",
                backGroundColor: Colors.white,
                forGroundColor: Color(0xff1877F2),
              ),
              SizedBox(height: 24),
              Center(
                child: Image.asset(
                  "assets/image/meta_logo.png",
                  height: 100,
                  width: 100,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
