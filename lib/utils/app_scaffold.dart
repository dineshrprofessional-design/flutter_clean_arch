import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({super.key, required this.body});
  final Widget body;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      // appBar: AppBar(backgroundColor: Theme.of(context).primaryColor),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration:  BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF8C25F4).withValues(alpha: 0.7), // top-left purple
                  Theme.of(context).primaryColor,
                  Theme.of(context).primaryColor,
                  Color(0xFF8C25F4).withValues(alpha: 0.7), // bottom-right dark blue
                ],
                stops: [0.0, 0.20, 0.80, 1.0],
              ),
            ),
          ),
          body,
        ],
      ),
    );
  }
}
