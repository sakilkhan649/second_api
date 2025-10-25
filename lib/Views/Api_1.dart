import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

class Api1 extends StatefulWidget {
  const Api1({super.key});

  @override
  State<Api1> createState() => _Api1State();
}

class _Api1State extends State<Api1> {

  List<dynamic>posts=[];


 Future fetcData()async{
   final url=Uri.parse("https://randomuser.me/api/?results=100");
   final response=await http.get(url);
   if(response.statusCode == 200){
     print("success");
     final jsonData=jsonDecode(response.body);
     final postList=jsonData["results"] as List;
     //print(postList.length);
     setState(() {
       posts=postList;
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
                    child: Image.network(data["picture"]["thumbnail"],fit: BoxFit.cover,)),
                title: Text(data["name"]["first"]),
                subtitle: Text(data["location"]["state"]),
              ),
            );
          }
      )
    );
  }
}
