import 'package:flutter/material.dart';
import 'package:navigate_route/providers/counter_provider.dart';
import 'package:provider/provider.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  static String routeName = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String new_message = context.watch<CounterProvider>().message;

    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$new_message', style: Theme.of(context).textTheme.bodyLarge),
            SizedBox(height: 5.0),
            ElevatedButton(
              onPressed: () async {
                context.read<CounterProvider>().textdetail(
                  'This is data from home page',
                );
                Navigator.pushNamed(context, DetailScreen.routeName);
              },
              child: Text('Go to Detail Screen.'),
            ),
          ],
        ),
      ),
    );
  }
}