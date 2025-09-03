import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wedding/const.dart';
import 'package:wedding/table/db_helprer.dart';
import 'package:wedding/user/login.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  DBHelper? dbRef;
  bool _obscureText = true;
  final TextEditingController _email =  TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _mobile = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dbRef = DBHelper.getInstance;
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
    _name.dispose();
    _mobile.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Constant.background,
      body: SafeArea(
        child: SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                 SizedBox(height: 5),

                 Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Sign Up",
                    style: TextStyle(fontFamily: 'Yesteryear', fontSize: 50, fontWeight: FontWeight.w400, fontStyle: FontStyle.normal, color: Colors.black87,),
                  ),
                ),

                SizedBox(height: 10),


                SizedBox(
                  height: 150,
                  child: Image.asset(
                    'assets/images/img.png',
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(height: 30),

                // Sign
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFFF9F3EF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                       Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Sign up in to your account",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                       SizedBox(height: 10),

                      // email
                      TextField(
                        controller: _email,
                        inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                        maxLength: 50,
                        decoration: InputDecoration(
                          counterText: "",
                          hintText: "Email",
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.pink.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding:  EdgeInsets.symmetric(
                              vertical: 14, horizontal: 12),
                        ),
                      ),
                       SizedBox(height: 10),

                      //phone
                      TextField(

                        controller: _mobile,
                        maxLength: 10,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: InputDecoration(
                          counterText: "",
                          hintText: "Mobile number",

                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.pink.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding:  EdgeInsets.symmetric(
                              vertical: 14, horizontal: 12),
                        ),
                      ),
                      SizedBox(height: 10),

                      //Name
                      TextField(
                        maxLength: 50,
                        keyboardType: TextInputType.name,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],
                        controller: _name,
                        decoration: InputDecoration(
                          counterText: '',
                          hintText: "User Name",

                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.pink.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding:  EdgeInsets.symmetric(
                              vertical: 14, horizontal: 12),
                        ),
                      ),
                      SizedBox(height: 10),

                      // Password
                      TextFormField(
                        maxLength: 15,
                        keyboardType: TextInputType.text,
                        inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                        controller: _password,
                        obscureText: _obscureText,
                        decoration: InputDecoration(
                          hintText: 'Enter password',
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


                      // Sign Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () async{

                            final name = _name.text.trim();
                            final email = _email.text.toString();
                            final mobileText = _mobile.text.trim();
                            final password = _password.text.trim();

                            if (name.isEmpty || email.isEmpty || mobileText.isEmpty || password.isEmpty) {
                              showMessage(context, "Please fill all fields");
                            }else{
                              final ret = await dbRef!.adduser(name: _name.text, email: _email.text, mobile: int.parse(_mobile.text), password: _password.text);
                              if(ret){showMessage(context, "accessfully sginup");}
                            }
                            _name.clear();
                            _email.clear();
                            _mobile.clear();
                            _password.clear();
                            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Login()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Color(0xFFB86B6B),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child:  Text(
                            "SIGN UP",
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

                     Text("Don’t have an account? "),
                    MouseRegion(  cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          // navigate to sign up
                          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Login()));
                        },
                        child: Text(
                          "Login Page",
                          style: TextStyle(
                            color: Colors.deepOrange,
                            fontWeight: FontWeight.w600,
                          ),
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


