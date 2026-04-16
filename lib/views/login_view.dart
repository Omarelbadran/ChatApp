import 'package:chat_app/views/sign_up_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../constants.dart';
import '../helper/show_snack_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'chat_view.dart';
class LoginView extends StatefulWidget {
  LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
 String? email;

 String? password;

 bool? isLoading;

 GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading = false,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body:Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8 , vertical: 150),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset(kLogo),
                  Text('Scholar Chat' , style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontFamily: 'pacifico'
                  ),
                  ),
                  SizedBox(height: 60),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('LOGIN' , style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                    ),
                    ),
                  ),
                  SizedBox(height: 16),
                  CustomTextField(
                    onChanged: (data){
                      email = data;
                    },
                    hintText: 'Email',
                  ),
                  SizedBox(height: 10),

                  CustomTextField(
                    onChanged: (data){
                      password = data;
                    },
                    hintText: 'Password',
                  ),
                  SizedBox(height: 18),

                  CustomButton(
                    onPressed: () async {
                      if(formKey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {

                        });
                        try {
                          await logInUser();
                          Navigator.of(context).push(MaterialPageRoute(builder: (context){
                            return ChatView();
                          },
                          ),
                          );
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'user-not-found') {
                            showSnackBar(context, 'No user found for that email');
                          } else if (e.code == 'wrong-password') {
                            showSnackBar(context, 'wrong password provided for that user');
                          }
                        } catch(e){
                          showSnackBar(context, 'there was an error');
                        }
                        isLoading = false;
                        setState(() {

                        },
                        );
                      }
                    },
                    text: 'Login',
                  ),
                  SizedBox(height: 6),

                  RichText(
                    text: TextSpan(
                      children:[
                    TextSpan(
                      text: "don't have an account ?" , style:
                        TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                    ),
                        TextSpan(
                          text: ' Sign Up' , style:
                            TextStyle(
                              fontSize: 18,
                              color: Color(0xffC7EDE6),
                            ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>  SignUpView(),
                                ),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> logInUser() async {
    UserCredential user = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email!, password: password!);
  }
}



