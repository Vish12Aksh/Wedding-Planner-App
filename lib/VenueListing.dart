import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:wedding/const.dart';
import 'package:wedding/table/db_helprer.dart';

class VenueListingPage extends StatefulWidget {
  const VenueListingPage({super.key});

  @override
  State<VenueListingPage> createState() => _VenueListingPageState();
}

class _VenueListingPageState extends State<VenueListingPage>{

   List<Map<String,dynamic>> alllistdata = [];
   double bud = 3;
   double cap = 3;
   DBHelper? dbRef;

   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dbRef = DBHelper.getInstance;
    getinitelnode();

  }


  void getinitelnode([int a = 0, int b = 0]) async{

    alllistdata =  await dbRef!.listVenue(a,b);

    setState(() {

    });
  }

  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Constant.background,
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Hotel Venue Listing', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color:Colors.black87 ),),

                          Image.asset('assets/images/img.png' , height: 50 , fit: BoxFit.contain,),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.yellow,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Budget", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                              Text('${bud.round().toString()}')
                            ],
                          ),
                          Slider(
                              value: bud,
                              min: 1,
                              max: 100000,
                              divisions: 15,
                              label: bud.round().toString(),
                              activeColor: Colors.pink,
                              inactiveColor: Colors.pink.shade400,
                              onChanged: (value){setState(() {
                                bud = value;
                          });}),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Capacity', style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold, ),),
                              Text('${cap.round().toString()}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)
                            ],
                          ),
                          Slider(
                              value: cap,
                              min: 1,
                              max: 1000,
                              divisions: 10,
                              label: cap.round().toString(),
                              activeColor: Colors.green,
                              inactiveColor: Colors.pink.shade400,
                              onChanged: (value){setState(() {
                                cap = value;
                              });}),
                          ElevatedButton(onPressed: () {

                            getinitelnode( bud.toInt(), cap.toInt());
                          }, child: Text('Fliter'))

                        ],
                      ),
                      ),
                      SizedBox(height: 10),
                      Expanded(
                          child: alllistdata.isNotEmpty ? ListView.builder(
                              itemCount: alllistdata.length,
                              itemBuilder: (_,index){
                                return buildVenueCard(title: alllistdata[index]['Venue'], location: alllistdata[index]['location'], price: '${alllistdata[index]['price']}', capacity: '${alllistdata[index]['capacity']}');

                          })
                              : Center(child: Text('No data', style: TextStyle(fontSize: 16),),)

                      )
                    ],
                  ),
          )
      ),
    );
  }

 Widget buildVenueCard({required String title, required String location, required String price, required String capacity}) {

   return Container(
     margin:  EdgeInsets.only(bottom: 15),
     padding:  EdgeInsets.all(16),
     decoration: BoxDecoration(
       color: Colors.white,
       borderRadius: BorderRadius.circular(20),
       boxShadow: [
         BoxShadow(
           color: Colors.black12,
           blurRadius: 6,
           offset:  Offset(0, 3),
         ),
       ],
     ),
     child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         Text(title,
             style:  TextStyle(
                 fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
         Text('Address: ${location}', style:  TextStyle(color: Colors.black54)),
          SizedBox(height: 8),
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             Text('Price ${price}',
                 style:  TextStyle(
                     fontSize: 16, fontWeight: FontWeight.w500)),
             Text('capacity ${capacity}',
                 style:  TextStyle(
                     fontSize: 16, fontWeight: FontWeight.w500)),
           ],
         ),
       ],
     ),
   );
  }
}
