import 'package:flutter/material.dart';
import 'package:ucigenda/core/ui/widgets/ucigenda_drawer.dart';

class HomePage extends StatefulWidget {
  static const String routeName = '/';

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      drawer: const UCIgendaDrawer(),
      body: const Center(child: Text('Welcome to UCIgenda')),
    );
  }
}
