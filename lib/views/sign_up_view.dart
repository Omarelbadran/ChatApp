import 'package:chat_app/constants.dart';
import 'package:chat_app/views/chat_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../helper/show_snack_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
class SignUpView extends StatefulWidget {
   SignUpView({super.key,
  });

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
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
                    child: Text(
                      'Signup' , style: TextStyle(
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
                          await signUpUser();
                          Navigator.of(context).push(MaterialPageRoute(builder: (context){
                            return ChatView();
                          },
                          ),
                          );                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            showSnackBar(context, 'weak-password');
                          } else if (e.code == 'email-already-in-use') {
                            showSnackBar(context, 'email already exixts');
                          }
                        } catch(e){
                          showSnackBar(context, 'there was an error');
                        }
                        isLoading = false;
                        setState(() {

                        });
                      }
                    },
                    text: 'SignUp',
                  ),
                  SizedBox(height: 6),

                  RichText(
                    text: TextSpan(
                      children:[
                        TextSpan(
                          text: "already have an account?  " , style:
                        TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        ),
                        TextSpan(
                            text: 'Login' , style:
                        TextStyle(
                          fontSize: 18,
                          color: Color(0xffC7EDE6),
                        ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pop(
                                context
                              );
                            },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }


  Future<void> signUpUser() async {
     UserCredential user = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email!, password: password!);
  }
}
