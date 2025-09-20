import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAB',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  // Added the variable of the items to be used for the loop
  final List<Map<String, dynamic>> products = [
    {
      "name": "Laptop", 
      "desc": "Powerful gaming laptop", 
      "icon": Icons.laptop
    },
    {
      "name": "Phone", 
      "desc": "Latest smartphone", 
      "icon": Icons.phone_android
    },
    {
      "name": "Headphones",
      "desc": "Noise-cancelling headphones",
      "icon": Icons.headphones,
    },
    {
      "name": "Camera",
      "desc": "DSLR camera for photography",
      "icon": Icons.camera_alt,
    },
    {
      "name": "Watch",
      "desc": "Smartwatch with fitness tracking",
      "icon": Icons.watch_later,
    },
    {
      "name": "Shoes",
      "desc": "Comfortable running shoes",
      "icon": Icons.directions_run,
    },
    {
      "name": "Bag", 
      "desc": "Stylish leather backpack", 
      "icon": Icons.backpack},
    {
      "name": "Book",
      "desc": "Interesting novel to read",
      "icon": Icons.menu_book,
    },
    {
      "name": "TV",
      "desc": "4K Ultra HD Smart TV", 
      "icon": Icons.tv
    },
    {
      "name": "Car",
      "desc": "Luxury electric car",
      "icon": Icons.directions_car,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListView of Products"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
       body: ListView.custom(
        childrenDelegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            var product = products[index]; // Initialized the variable product
            return ListTile(
              leading: Icon(product["icon"], color: Colors.grey), // used the icon from the product tas gi color grey
              title: Text(product["name"]), // used the product name from product variable
              subtitle: Text(product["desc"]), // used the product name from product variable
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Clicked: ${product["name"]}")),
                );
              },
            );
          },
          childCount: 10, // I decreased the number of items from 20 to 10.
        ),
      ),
    );
  }
}
