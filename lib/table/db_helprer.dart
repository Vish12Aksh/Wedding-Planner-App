import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper{

  DBHelper._();

  static final DBHelper getInstance = DBHelper._();
  static final String Table_user = "USERS";
  static final String Table_check = "CHECKLIST";
  static final String Table_listVenue = "LISTVenue";
  int a  = 0;




  // db open

  Database? myDB;

  Future<Database> getmyDB() async{

     // var MyDB  = myDB ?? await openDB();
    myDB ??= await openDB();
    return myDB!;

  }

  Future<Database> openDB() async{
    Directory appDir = await getApplicationDocumentsDirectory();
    
    String dbPath = join(appDir.path , "note.db");
    
    return await openDatabase(dbPath, onCreate: (db, version) async {

      // create table
    try {
      db.execute('''
  CREATE TABLE $Table_user (
    s_no INTEGER PRIMARY KEY AUTOINCREMENT,
    user_name VARCHAR(50),
    user_email VARCHAR(50) UNIQUE,
    user_mobile INTEGER UNIQUE,
    password VARCHAR(50),
    status BOOLEAN NOT NULL DEFAULT 1
  )
''');

      db.execute('''
  CREATE TABLE $Table_check (
    s_no INTEGER PRIMARY KEY AUTOINCREMENT,
    title VARCHAR(50),
    icon VARCHAR(50) NOT NULL,
    done INTEGER NOT NULL DEFAULT 0
  )
''');

      db.execute('''
  CREATE TABLE $Table_listVenue (
    s_no INTEGER PRIMARY KEY AUTOINCREMENT,
    Venue TEXT NOT NULL,
    location TEXT,
    price INTEGER,
    capacity INTEGER
  )
''');

    }
    catch(n) {
     print(n);
    }






    }, version: 1);
  }

  Future<bool> adduser({required String name, required String email,required int mobile, required String password}) async{
    var db = await getmyDB();

    int rowE =  await db.insert(Table_user, {
      'user_name': name,
      'user_email': email,
      'user_mobile': mobile,
      'password': password,
    });
    return rowE>0;
  }

  Future<bool>  addCheck({ required String title, required String icon, required int userMobile}) async {
    var db = await getmyDB();

    int rowA = await db.insert(Table_check,
      {
        'title': title,
        'icon': icon,

      },
    );
    return rowA>0;
  }

  Future<bool> addlistVenue({ required String Venue, required String location, required int price, required int capacity}) async {
    var db = await getmyDB();

    int rowB = await db.insert(Table_listVenue,
      {
        'Venue': Venue,
        'location': location,
        'price': price,
        'capacity': capacity
      },
    );
    return rowB>0;
  }

  Future<List<Map<String, dynamic>>> checkLoginSystem({required String email, required String password}) async {
    var db = await getmyDB();

    List<Map<String, dynamic>> result = await db.query(Table_user,  columns: ['status'], where: 'user_email = ? AND password = ?', whereArgs: [email, password],);

    return result;
  }

  Future<List<Map<String, dynamic>>> listVenue(int a , int b) async {
    var db = await getmyDB();

    List<Map<String, dynamic>> allVenue = [];
    if (a == 0 && b == 0) {
      allVenue = await db.query(Table_listVenue);
    } else {
      allVenue = await db.query(Table_listVenue, where: 'price > ? AND capacity > ?', whereArgs: [a, b],);

    }
    return allVenue;
  }

  Future<List<Map<String, dynamic>>> fetchcheck() async {

    var db = await getmyDB();
    List<Map<String, dynamic>>  allVenue1 = await db.query(Table_check);

    return allVenue1;

  }

  Future<void> insertdatecheck() async {

    if (a == 0) {
    var db = await getmyDB();
    final List<Map<String, dynamic>> checklistData = [
      {"title": "Venue Booking", "icon": 'Icons.home'},
      {"title": "Photography", "icon": 'Icons.camera_alt'},
      {"title": "Catering", "icon": 'Icons.restaurant'},
      {"title": "Mehendi", "icon": 'Icons.brush'},
      {"title": "Sangeet", "icon": 'Icons.music_note'},
      {"title": "Honeymoon Booking", "icon": 'Icons.beach_access'},
     ];

      for (final itemData in checklistData) {
         int vb = await db.insert(Table_check,
            {
              'title':  itemData['title'],
              'icon': itemData['icon'],
            },);
      }
      a = 67;
    }

  }

  Future<void> updateCheckStatus(int sNo, int b) async {
    final db = await getmyDB();
    if(b == 0){
      await db.update(Table_check, {'done': 1}, where: 's_no = ?', whereArgs: [sNo],);
    }else{
      await db.update(Table_check, {'done': 0}, where: 's_no = ?', whereArgs: [sNo],);}

  }

}