import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:replica/home_binding.dart';
import 'package:replica/home_page.dart';

void main() {
  
  runApp(GetMaterialApp(
    initialBinding: HomeBinding(),
    home: HomePage(),
  ));
}


// class MyApp extends StatelessWidget {
// const MyApp({ Key? key }) : super(key: key);

//   @override
//   Widget build(BuildContext context){
//     return MaterialApp(
//       title:"on main page",
      
//       home: HomePage(),
      
//     );
//   }
// }

