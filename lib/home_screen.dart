import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:recipeapp_futurebuilder/recipe_model.dart';

class RecipeApp extends StatefulWidget {
  const RecipeApp({super.key});

  @override
  State<RecipeApp> createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {

 late Future<RecipeModelApi?> futureData;
 @override
 void initState(){
  super.initState();
  futureData=getData();
 }


Future<RecipeModelApi?> getData() async {
  try{
    String url="https://dummyjson.com/recipes";
    http.Response res=await http.get(Uri.parse(url));
    if(res.statusCode==200){
      return RecipeModelApi.fromJson(json.decode(res.body));
    }
    else{
      throw Exception("failed to load data");
    }
  }catch(e){
    debugPrint(e.toString());
  }
  return null;
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recipe App"),
      backgroundColor: Colors.blue,centerTitle: true),
      body: FutureBuilder(future: futureData, builder: (context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(child: CircularProgressIndicator());  
        }
        else if(snapshot.hasError){
          return Center(child: Text("error:${snapshot.error}"));
        }else if
          (snapshot.hasData && snapshot.data !=null){
            final recipes=snapshot.data!.recipes;
            return GridView.builder(gridDelegate:
             SliverGridDelegateWithFixedCrossAxisCount
             (crossAxisCount: 2,mainAxisSpacing: 1,crossAxisSpacing: 1,childAspectRatio: 0.7), 
             itemCount: recipes.length,
             itemBuilder: (context,index){
              final Recipe=recipes[index];

              return GestureDetector(
                onTap: () {
                 Navigator.push(context, 
                 MaterialPageRoute(builder: (context)=>PageRecipe(recipes:Recipe),
                 ),
                 );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.blue,
                        width: 2,
                      ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 0,
                            spreadRadius: 1,
                          ),
                        ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            height: 150,
                            width: 170,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(image: NetworkImage(Recipe.image),
                              fit:BoxFit.cover,
                              ),
                             
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10
                        ),
                        Text(Recipe.name,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                        ),
                        Text(Recipe.cuisine,style: TextStyle(fontSize: 20)),
                      ],
                    ),
                  ),
                ),
              );
             });
        }else{
          return Center(child: Text("No Data Available"));
        }
      }),
    );
  }
}