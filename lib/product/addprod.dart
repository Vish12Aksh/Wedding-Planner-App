import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wedding/const.dart';
import 'package:wedding/table/db_helprer.dart';


class AddProd extends StatefulWidget {
  const AddProd({super.key});

  @override
  State<AddProd> createState() => _AddProdState();
}

class _AddProdState extends State<AddProd> {
  DBHelper? dbRef;
  bool _obscureText = true;
  final TextEditingController _email = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _userMobile = TextEditingController();
  final TextEditingController _venue = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _price = TextEditingController();
  final TextEditingController _capacity = TextEditingController();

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
    _name.dispose();
    _userMobile.dispose();
    _venue.dispose();
    _location.dispose();
    _price.dispose();
    _capacity.dispose();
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
                    "ADD CLIENT DETail AND REQURIED",
                    style: TextStyle(fontFamily: 'Yesteryear', fontSize: 20, fontWeight: FontWeight.w400, fontStyle: FontStyle.normal, color: Colors.black87,),
                  ),
                ),

                SizedBox(height: 10),


                SizedBox(
                  height: 100,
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


                      // email
                      TextField(
                        controller: _email,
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

                        controller: _userMobile,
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
                        controller: _name,
                        maxLength: 50,
                        keyboardType: TextInputType.name,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],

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

                      //Venu
                      TextField(
                        controller: _venue,
                        maxLength: 50,
                        keyboardType: TextInputType.name,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],

                        decoration: InputDecoration(
                          counterText: '',
                          hintText: "Venue Name",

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

                      //LOcation
                      TextField(
                        controller: _location,
                        maxLength: 50,
                        keyboardType: TextInputType.name,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],

                        decoration: InputDecoration(
                          counterText: '',
                          hintText: "Location Name",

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

                      //Price
                      TextField(
                        controller: _price,
                        maxLength: 5,

                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],

                        decoration: InputDecoration(
                          counterText: '',
                          hintText: "Enter Price",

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

                      //capacity
                      TextFormField(
                        controller: _capacity,
                        maxLength: 3,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.pink.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),

                          counterText: '',
                          hintText: "Enter Capacity (0 - 999)",
                        ),

                      ),
                      SizedBox(height: 10),

                      // add prod buttom
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () async{

                            final String name = _name.text.trim();
                            final String email = _email.text.trim();
                            final String userMobile = _userMobile.text.trim();
                            final String venue = _venue.text.trim();
                            final String location = _location.text.trim();
                            final String price = _price.text.trim();
                            final String capacity = _capacity.text.trim();
                            if (name.isEmpty || email.isEmpty || userMobile.isEmpty || venue.isEmpty || location.isEmpty || price.isEmpty || capacity.isEmpty) {
                              showMessage(context, "Please fill all fields");
                            } else {
                              int mobiles = int.tryParse(userMobile) ?? 0;
                              int prices = int.tryParse(price) ?? 0;
                              int capacitys = int.tryParse(capacity) ?? 0;

                              final ret = await dbRef!.addlistVenue(Venue: venue, location: location, price: prices, capacity: capacitys);
                              if(ret){showMessage(context, "accessfully sginup");}
                              _email.clear();
                              _name.clear();
                              _userMobile.clear();
                              _venue.clear();
                              _location.clear();
                              _price.clear();
                              _capacity.clear();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Color(0xFFB86B6B),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child:  Text(
                            "Add Client",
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


              ],
            ),
          ),
        ),
      ),
    );
  }
}


