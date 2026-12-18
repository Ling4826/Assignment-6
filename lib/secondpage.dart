import 'package:material_ui/material_ui.dart';
import 'main.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SecondPage')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('SecondPage'),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, mainRoute),
              child: Text('Go to MainPage'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, thirdRoute),
              child: Text('Go to ThirdPage'),
            ),
          ],
        ),
      ),
    );
  }
}
