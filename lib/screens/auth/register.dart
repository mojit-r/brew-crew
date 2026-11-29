import 'package:brew_crew/shared/loader.dart';
import 'package:flutter/material.dart';

import 'package:brew_crew/services/auth.dart';
import 'package:brew_crew/shared/constants.dart';

class Register extends StatefulWidget {
  final VoidCallback toggleView;

  const Register({super.key, required this.toggleView});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  AuthService auth = AuthService();

  String email = '';
  String password = '';

  bool isLoading = false;
  String error = '';
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[100],
      appBar: AppBar(
        title: Text('Sign up to Brew Crew'),
        elevation: 0.0,
        backgroundColor: Colors.brown[400],
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: ElevatedButton.icon(
              label: Text('Sign In'),
              icon: Icon(Icons.person),
              onPressed: widget.toggleView,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[50],
                foregroundColor: Colors.black,
              ),
            ),
          ),
        ],
      ),
      body: isLoading
          ? Center(
              child: Loader(
                size: 40,
                circleMinSize: 10,
                circleMaxSize: 25,
                color: Colors.brown,
              ),
            )
          : Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 50),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    TextFormField(
                      onTapOutside: (event) =>
                          FocusManager.instance.primaryFocus?.unfocus(),
                      decoration: textInputDecoration.copyWith(
                        hintText: 'Email',
                      ),
                      validator: (value) => value!.isEmpty
                          ? 'the feild cannot be kept empty'
                          : null,
                      onChanged: (value) async {
                        setState(() {
                          email = value;
                        });
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      onTapOutside: (event) =>
                          FocusManager.instance.primaryFocus?.unfocus(),
                      decoration: textInputDecoration.copyWith(
                        hintText: 'Password',
                      ),
                      obscureText: true,
                      validator: (value) => value!.length < 6
                          ? 'the password should be of minimum 6 characters'
                          : null,
                      onChanged: (value) async {
                        setState(() {
                          password = value;
                        });
                      },
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.pink[400],
                      ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            isLoading = true;
                          });
                          final result = await auth
                              .registerUserWithEmailAndPassword(
                                email,
                                password,
                              );
                          if (result == null) {
                            setState(() {
                              isLoading = false;
                              error = 'enter valid user credentials';
                            });
                          }
                        }
                      },
                      child: Text('Register'),
                    ),
                    SizedBox(height: 12),
                    Text(
                      error,
                      style: TextStyle(color: Colors.red, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
