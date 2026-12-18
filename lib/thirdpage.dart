import 'package:material_ui/material_ui.dart';
import 'main.dart';

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ThirdPage')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('ThirdPage'),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, mainRoute),
              child: Text('Go to MainPage'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, secondRoute),
              child: Text('Go to SecondPage'),
            ),
          ],
        ),
      ),
    );
  }
}
