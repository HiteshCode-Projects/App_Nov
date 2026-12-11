// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatefulWidget {
//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   int count = 0;

//   void increaseCount() {
//     setState(() {
//       count++;
//     });
//     print(count);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("Counter App")),

//         body: Center(
//           child: Text(
//             "Cart/Like/Counter  $count   ",
//             style: TextStyle(fontSize: 24),
//           ),
//         ),

//         floatingActionButton: FloatingActionButton(
//           onPressed: increaseCount,
//           child: Icon(Icons.add),
//         ),
//       ),
//     );
//   }
// }

//Example 2 - Them
import 'package:flutter/material.dart';

void main() {
  runApp(ThemeApp());
}

class ThemeApp extends StatefulWidget {
  @override
  State<ThemeApp> createState() => _ThemeAppState();
}

class _ThemeAppState extends State<ThemeApp> {
  bool isDark = false;

  void toggleThem() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(


         theme: isDark ? ThemeData.dark() : ThemeData.light(),


      home: Scaffold(
        appBar: AppBar(title: Text("Theme App")),
        body: Center(
          child: Switch(
            value: isDark,
            onChanged: (value) {
              toggleThem();
            },
          ),
        ),
      ),
    );
  }
}
