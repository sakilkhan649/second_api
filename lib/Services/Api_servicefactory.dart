import 'package:http/http.dart'as http;
import 'dart:convert';

import 'package:secon_api/Models/FactoryModel2.dart';

class ApiServices{
 static Future<List<Factorymodel>?> fetcData()async{
    final url=Uri.parse("https://randomuser.me/api/?results=100");
    final response=await http.get(url);

    if(response.statusCode == 200){
      print("success");
      final jsonData=jsonDecode(response.body);
      final postList=jsonData["results"] as List;
      return postList.map((postJson)=>Factorymodel.fromJson(postJson)).toList();
      //print(postList.length);


      //
      // setState(() {
      //   // posts=postList;
      //   for(var post in postList){
      //
      //     posts.add(Factorymodel.fromJson(post));
      //
      //
      //     // posts.add(Factorymodel(
      //     //   name: post["name"]["first"],
      //     //   picture: post["picture"]["thumbnail"],
      //     //   location: post["location"]["state"],
      //     // ));
      //   }
      // });

    }else{
      print("Faild");
      return null;
    }

  }

}