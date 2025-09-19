


import 'dart:io';

import 'package:ads/models/todomodels.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class UserDataBase {

   Database?_database;

  Future<Database?>get database async{
    if(_database != null){
      return _database;
    }else{
      _database = await initializedatabse();
      return _database;
    }
  }

  // Todo Initilized Database

     initializedatabse()async{
      Directory directry = await getApplicationDocumentsDirectory();
      final path = join(directry.path,"user.db");
      final database =await openDatabase(path,version: 1,onCreate:_createdatabase );
      return database;
    }

    void _createdatabase(Database database,int version)async{
      final String createUserTable = '''
                      CREATE TABLE users(
                        userid INTEGER PRIMARY KEY AUTOINCREMENT,
                        username TEXT NOT NULL,
                        phone TEXT NOT NULL,
                        datetime TEXT NOT NULL,
                        dof TEXT NOT NULL,
                        bio TEXT,
                        contrycode TEXT,
                        gender TEXT,
                        useraddress TEXT,
                        userage INTEGER,
                        usercategry TEXT,
                        userimages TEXT,
                        email TEXT
                      )
                ''';
      await database.execute(createUserTable);
    }

    Future<String>adduserindatabase(TodoModels todomodels)async{
      var appclient  = await database;
      await appclient?.insert("users", todomodels.ToMap());
      return todomodels.username;
    }

    Future<List<TodoModels>>getuserdata()async{
      var appclient = await database;
     final List<Map<String,dynamic>>query  = await appclient!.query("users");
      return query.map((e)=>TodoModels.fromJson(e)).toList();
    }

    Future<void>deleteuser(int userid)async{
    final appclient = await database;
    await appclient!.delete("users",where: "userid = ?",whereArgs: [userid]);
    }

    Future<void>alldeleted(List<int> userids)async{
    final appclient = await database;
    print(userids);
    for (int userid in userids){
      await appclient!.delete("users",where: "userid = ?",whereArgs: [userid]);
    }
    }

    Future<void>updateduser(TodoModels todomodels)async{
    final appclient  = await database;
    await appclient!.update("users", todomodels.ToMap(),whereArgs: [todomodels.userid],where: "userid = ?");
    }

}