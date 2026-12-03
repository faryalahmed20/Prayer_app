import 'package:api_class/constants/colors.dart';
import 'package:api_class/models/post_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {


 List<Post> myList = [];
  bool isLoading = false;

   getPost() async {
     isLoading = true;
    setState(() {
      
    });
    String api = 'https://jsonplaceholder.typicode.com/posts';
    Uri url = Uri.parse(api);
    await Future.delayed(Duration(seconds: 2));
    var response = await http.get(url);
    isLoading = false;
    myList = postFromJson(response.body);
    setState(() {
      
    });
  
  }
@override
  void initState() {
    getPost();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      
      appBar: AppBar(
        leading: IconButton(onPressed: getPost//called as function as method referencing
        , icon: Icon(Icons.api)),
        backgroundColor: AppColors.appbarColor,
        foregroundColor: AppColors.fabIconColor,
        title: Text("Posts"),
      ),
     body: isLoading? Center(child: CircularProgressIndicator(color: AppColors.fabIconColor,backgroundColor: Colors.amber,),):ListView.builder(
      itemCount: myList.length,
      itemBuilder: ((context, index) {
        final singleitem = myList[index];
       
        return Container(
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.amber),
          child: Column(
            
            children: [
              Text(singleitem.title??''),
              Text(singleitem.body??''),


            ],
          ),

        );
      }))
    );
    
  }
}

//Access(id card uni) and refresh token()