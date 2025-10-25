import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';

import 'package:secon_api/Models/FactoryModel2.dart';
import 'package:secon_api/Services/Api_servicefactory.dart';

class Factoryapi extends StatefulWidget {
  const Factoryapi({super.key});

  @override
  State<Factoryapi> createState() => _FactoryapiState();
}

class _FactoryapiState extends State<Factoryapi> {

  //
  // List<Factorymodel>posts=[];
  //
  // //
  // // Future fetcData()async{
  // //   final url=Uri.parse("https://randomuser.me/api/?results=100");
  // //   final response=await http.get(url);
  // //   if(response.statusCode == 200){
  // //     print("success");
  // //     final jsonData=jsonDecode(response.body);
  // //     final postList=jsonData["results"] as List;
  // //     //print(postList.length);
  // //
  // //     setState(() {
  // //       // posts=postList;
  // //       for(var post in postList){
  // //
  // //         posts.add(Factorymodel.fromJson(post));
  // //
  // //
  // //         // posts.add(Factorymodel(
  // //         //   name: post["name"]["first"],
  // //         //   picture: post["picture"]["thumbnail"],
  // //         //   location: post["location"]["state"],
  // //         // ));
  // //       }
  // //     });
  // //
  // //   }else{
  // //     print("Faild");
  // //   }
  // //
  // // }
  // @override
  // void initState() {
  //   super.initState();
  //   fetcData();
  // }
  //
  // fetcData()async{
  //   final data = await ApiServices.fetcData();
  //   print(data!.length);
  //   setState(() {
  //     posts=data;
  //   });
  //
  // }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("API1"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body:FutureBuilder(
            future: ApiServices.fetcData(),
            builder: (context,snapshot){

              if(snapshot.connectionState == ConnectionState.waiting){
                return Center(
                  child: CircularProgressIndicator(),
                );
              }

              return ListView.builder(
                  itemCount:snapshot.data!.length,
                  itemBuilder: (context,index){
                    final data=snapshot.data![index];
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
              );

            }
        )
    );
  }
}
