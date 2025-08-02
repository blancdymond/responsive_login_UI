import 'package:flutter/material.dart';
import 'package:responsive_login_ui/pallete.dart';
import 'package:responsive_login_ui/widgets/gradient_button.dart';
import 'package:responsive_login_ui/widgets/login_field.dart';
// import 'package:flutter_svg/svg.dart';

import 'widgets/social_buttons.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.asset('assets/images/signin_balls.png'),
              Text(
                'Sign in.',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 50),
              ),
              const SizedBox(height: 50),
              SocialButtons(iconPath: 'assets/svgs/g_logo.svg', label: 'Continue with Google',),
              const SizedBox(height: 20),
              SocialButtons(iconPath: 'assets/svgs/f_logo.svg', label: 'Continue with Facebook', horizontalPadding: 90,),
              const SizedBox(height: 10),
              Text('or', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),),
              const SizedBox(height: 10),
              const LoginField(hintText: 'Email', iconName: Icon(Icons.email_rounded),),
              const SizedBox(height: 20),
              const LoginField(hintText: 'Password', iconName: Icon(Icons.password_rounded,),),
              const SizedBox(height: 20),
              GradientButton(),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Dont have an account?', 
                  style: TextStyle(fontSize: 15, color: Pallete.whiteColor, fontWeight: FontWeight.w100),),
                  const SizedBox(width: 8,),
                  Text('Create Account', 
                  style: TextStyle(fontSize: 15, color: Pallete.whiteColor, fontWeight: FontWeight.w600),),
                ],
              ),
              const SizedBox(height: 8),
              Text('Forgot Password', 
                  style: TextStyle(fontSize: 15, color: Pallete.whiteColor, fontWeight: FontWeight.w600),),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
