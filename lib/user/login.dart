import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wedding/const.dart';
import 'package:wedding/scrreen.dart';
import 'package:wedding/table/db_helprer.dart';
import 'package:wedding/user/sginup.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  bool _obscureText = true;
  DBHelper? dbRef;
  final TextEditingController _email =  TextEditingController();
  final TextEditingController _password = TextEditingController();


  @override
  void initState() {
    // TODO: implement initState
    dbRef = DBHelper.getInstance;
    super.initState();
  }
  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void showMessage(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: Duration(seconds: 2), // show for 2 seconds
      ),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Constant.background,
      body: SafeArea(
        child: SingleChildScrollView(

          child: Padding(
            padding:  EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                 SizedBox(height: 20),

                 Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Login",
                    style: TextStyle(fontFamily: 'Yesteryear', fontSize: 50, fontWeight: FontWeight.w400, fontStyle: FontStyle.normal, color: Colors.black87,),
                  ),
                ),

                SizedBox(height: 20),

                SizedBox(
                  height: 250,
                  child: Image.asset(
                    'assets/images/img.png',
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(height: 20),


                Container(
                  padding:  EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFFF9F3EF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                       Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Log in to your account",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),

                      TextField(
                        controller: _email,

                        inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                        maxLength: 50,
                        decoration: InputDecoration(
                          hintText: "Email ",
                          counterText: "",
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.pink.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 14, horizontal: 12),
                        ),
                      ),
                       SizedBox(height: 10),

                      TextFormField(
                        controller: _password,
                        obscureText: _obscureText,

                        decoration: InputDecoration(
                          hintText: 'password',
                          filled: true,
                          fillColor: Colors.transparent,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureText ? Icons.visibility_off : Icons.visibility,
                              color: Colors.grey,
                            ),
                            onPressed: _toggleVisibility,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(23),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.pink.shade300,
                                width: 2,)
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Colors.blue.shade300,
                              width: 2,
                            ),
                          ),
                        ),
                        style:  TextStyle(color: Colors.black),
                      ),

                       SizedBox(height: 10),


                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize:  Size(50, 30),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child:  Text(
                            'Forget password',
                            style: TextStyle(color: Colors.black54),
                          ),
                        ),
                      ),
                       SizedBox(height: 10),


                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () async{

                            final email = _email.text.toString();
                            final password = _password.text.trim();

                            if( email.isEmpty  || password.isEmpty) {showMessage(context, "Please fill all fields");}
                            else{
                              List<Map<String, dynamic>> allnode = await dbRef!.checkLoginSystem(email: email, password: password);
                              if(allnode.isEmpty){showMessage(context, 'Please register your account');}

                              else{if(allnode[0]['status'] == 1){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> MainScreen()));
                                }
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Color(0xFFB86B6B),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child:  Text(
                            "LOG IN",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don’t have an account? "),
                    GestureDetector(
                      onTap: () {
                        // navigate to sign up
                        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Signup()));
                      },
                      child: const Text(
                        "Sign up",
                        style: TextStyle(
                          color: Colors.deepOrange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
