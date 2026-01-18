import 'package:app/utils/Routes.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  String name ="";
  bool changeButton = false;

  final _formkey = GlobalKey<FormState>(

  );

  moveToHome(BuildContext context) async{
    if(_formkey.currentState!.validate()) {
      setState(() {
        changeButton = true;
      });
      await Future.delayed(Duration(seconds: 1));
      await Navigator.pushNamed(context, MyRoutes.HomeRoute,);
      setState(() {
        changeButton = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       backgroundColor: Colors.deepPurple,
     ),
  backgroundColor: Colors.white,
          body:
          Container(
              child: SingleChildScrollView(
                child: Form(
                  key: _formkey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/img/login.png',
                        fit: BoxFit.cover,
                        height: 200,
                      ),

                      const SizedBox(height: 28),

                    Text(
                        "Welcome $name",
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 32,
                        ),

                          child: Column(
                            children: [
                              TextFormField(
                                decoration: const InputDecoration(
                                  hintText: "Enter username",
                                  labelText: "Username",
                                ),

                               validator: (value) {
                                  if( value ==null || value.isEmpty) {
                                    return "username cannot be empty";
                                  }
                                  return null;
                               },
                               onChanged: (value){
                                  name = value;
                                  setState(() {
                                  });
                               },
                              ),

                              const SizedBox(height: 12),

                              TextFormField(
                                obscureText: true,
                                decoration: const InputDecoration(
                                  hintText: "Enter password",
                                  labelText: "Password",
                                ),
                                  validator: (value) {
                                    if(value ==null || value.isEmpty) {
                                      return "password cannot be empty";
                                    }else if (value.length <6) {
                                      return " Password length should atleast 6";
                                    }
                                    return null;
                                  }
                              ),

                              const SizedBox(height: 30),

                              Material(
                                    color: Colors.deepPurple,
                                    borderRadius:
                                    BorderRadius.circular(changeButton?20: 10),

                                child: InkWell(
                                  onTap: () => moveToHome(context),
                                  child: AnimatedContainer(
                                    duration: Duration(seconds: 1),
                                    width: changeButton? 40 :130,
                                    height: 40,

                                    alignment: Alignment.center,
                                    child: changeButton? Icon(Icons.done , color: Colors.white,): Text("Login", style: TextStyle(color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17 ,
                                    ),
                                    ),

                                  ),
                                ),
                              )

                            ],
                          ),
                        ),

                    ],
                  ),
                ),
              ),

          ),








    );
  }
}
