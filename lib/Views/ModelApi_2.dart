import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';

import 'package:secon_api/Models/Model1.dart';
class Modelapi2 extends StatefulWidget {
  const Modelapi2({super.key});

  @override
  State<Modelapi2> createState() => _Modelapi2State();
}

class _Modelapi2State extends State<Modelapi2> {



  List<PostModel>posts=[];


  Future fetcData()async{
    final url=Uri.parse("https://randomuser.me/api/?results=100");
    final response=await http.get(url);
    if(response.statusCode == 200){
      print("success");
      final jsonData=jsonDecode(response.body);
      final postList=jsonData["results"] as List;
      //print(postList.length);

      setState(() {
       // posts=postList;
        for(var post in postList){
          posts.add(PostModel(
            name: post["name"]["first"],
            picture: post["picture"]["thumbnail"],
            location: post["location"]["state"],
          ));
        }
      });

    }else{
      print("Faild");
    }

  }
  @override
  void initState() {
    super.initState();
    fetcData();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("API1"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body:ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context,index){
              final data=posts[index];
              return Card(
                child: ListTile(
                  leading: Container(
                      height: 50,
                      width: 50,
                      child: Image.network(data.picture,fit: BoxFit.cover,)),
                  title: Text(data.name),
                  subtitle: Text(data.location),
                ),
              );
            }
        )
    );
  }
}
