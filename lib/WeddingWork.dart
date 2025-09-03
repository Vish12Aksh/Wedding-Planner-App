import 'package:flutter/material.dart';
import 'package:wedding/const.dart';
import 'package:wedding/table/db_helprer.dart';


class WeddingWork extends StatefulWidget {
  const WeddingWork({super.key});

  @override
  State<WeddingWork> createState() => _WeddingWorkState();
}

class _WeddingWorkState extends State<WeddingWork> {
  final Map<String, IconData> iconMap = {
    'Icons.home': Icons.home,
    'Icons.camera_alt': Icons.camera_alt,
    'Icons.restaurant': Icons.restaurant,
    'Icons.brush': Icons.brush,
    'Icons.music_note': Icons.music_note,
    'Icons.beach_access': Icons.beach_access,
  };
  List<Map<String,dynamic>> alllistdata = [];
  DBHelper? dbRef;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dbRef = DBHelper.getInstance;
    getinitel();
    getinitelnode();

  }

  Future<void> getinitelnode() async{
   alllistdata = await dbRef!.fetchcheck();
    setState(() {
    });
  }

  Future<void> getinitel() async{
    await dbRef!.insertdatecheck();
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Constant.background,
      body: SafeArea(child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('WeddingWork\nChecking', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color:Colors.black87 ),),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Image.asset('assets/images/img.png' , height: 50 , fit: BoxFit.contain,),
              ),
            ],
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(10),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xFFF4E085)
              ),
              child: ListView.builder(
                itemCount: alllistdata.length,
                itemBuilder: (context , index){
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.tealAccent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black26)
                    ),
                    child: ListTile(
                      leading: Icon(iconMap[alllistdata[index]['icon']] ,color: Colors.black,),
                      title: Text(alllistdata[index]['title'], style: TextStyle(fontSize: 16),),

                      trailing: Checkbox(
                        value: alllistdata[index]['done'] == 0,
                        onChanged: (value) async {
                          await dbRef!.updateCheckStatus( alllistdata[index]['s_no'], alllistdata[index]['done']);
                          getinitelnode();
                        },
                        activeColor: Colors.blue,
                      ),
                    ),
                  );
                }
              )
            )
          ),
        ],
      )),
    );
  }
}
