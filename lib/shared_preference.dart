import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreference extends StatefulWidget {
  const SharedPreference({super.key});

  @override
  State<SharedPreference> createState() => _SharedPreferenceState();
}

class _SharedPreferenceState extends State<SharedPreference> {
  String name = "";
  int age = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Shared Preference",
          style: TextStyle(
              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
         FutureBuilder(
             future: SharedPreferences.getInstance(),
             builder: (context,AsyncSnapshot<SharedPreferences> snapshot){
                 return Text(snapshot.data?.getString("String") ?? "");
             }
         )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
          onPressed: ()async{
          SharedPreferences sp = await SharedPreferences.getInstance();

          sp.setInt("age", 20);
          sp.setDouble("num", 20.5);
          sp.setString("String", "Ahmad Hassan");
          sp.setBool("isLogin", false);
          
          // print(sp.getInt("age"));
          // print(sp.getDouble("num"));
          // print(sp.getString("String"));
          // print(sp.getBool("isLogin"));

          },
      child: const Icon(Icons.add,color: Colors.white,),
      ),
    );
  }
}
