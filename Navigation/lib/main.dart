import 'package:flutter/material.dart';
import 'package:navigation/screens/notes_screen.dart';
// import 'package:navigation/second_screen.dart';

// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: HomeScreen(),
//     );
//   }
// }
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Home Screen'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context) => SecondScreen(),));
//           }, child: Text('Go to second screen'),
//         ),
//       ),
//     );
//   }
// }

//use routing for navigation
// import 'package:flutter/material.dart';
// import 'package:navigation/second_screen.dart';

// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       initialRoute: '/',
//       routes: {
//         '/': (context) => const HomeScreen(),
//         '/second': (context) => const SecondScreen()
//       },
//     );
//   }
// }
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Home Screen'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: (){
//             Navigator.pushNamed(context, '/second');
//           }, child: Text('Go to second screen'),
//         ),
//       ),
//     );
//   }
// }



void main(){
  runApp(NoteApp());
}

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Note App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
            scaffoldBackgroundColor: const Color(0xFF1E1E1E)
      ),
      home: const NotesScreen() ,
    );
  }
}



