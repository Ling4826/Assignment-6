import 'package:material_ui/material_ui.dart';
import 'secondpage.dart';
import 'thirdpage.dart';
const String secondRoute = '/second';
const String thirdRoute = '/third';
const String mainRoute = '/';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainPage(),
      routes: {
      secondRoute: (context) => const SecondPage(),
      thirdRoute: (context) => const ThirdPage(),
},
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});
  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('MainPage')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('MainPage'),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, secondRoute),
              child: Text('Go to SecondPage'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, thirdRoute),
              child: Text('Go to ThirdPage'),
            ),
          ],
        ),
      ),
    );
  }
}
